
# rFactor 2 Automation Script

import pyautogui
import pydirectinput
import time
import os
import json
import xml.etree.ElementTree as ET
import pandas as pd
from pathlib import Path
from datetime import datetime
import re

class RFactor2Automator:
    def __init__(self, config_file='config.json'):
        # Load configuration
        with open(config_file, 'r') as f:
            self.config = json.load(f)
        
        self.setup_folder = Path(self.config['setup_folder'])
        self.rfactor2_path = Path(self.config['rfactor2_path'])
        self.output_file = Path(self.config['output_excel'])
        self.results_folder = self.rfactor2_path / "UserData" / "Log" / "Results"
        self.data = []
        
        # Create output directory if needed
        self.output_file.parent.mkdir(parents=True, exist_ok=True)
        
        # Safety settings for pyautogui
        pyautogui.FAILSAFE = True  # Move mouse to corner to abort
        pyautogui.PAUSE = 0.5  # 0.5 second pause between actions
        
        print(f"Setup folder: {self.setup_folder}")
        print(f"rFactor 2 path: {self.rfactor2_path}")
        print(f"Output file: {self.output_file}")
        print(f"Results folder: {self.results_folder}")
        
    def calibrate_ui(self):
        """Helper to find screen coordinates - run this first!"""
        print("="*60)
        print("UI CALIBRATION MODE")
        print("="*60)
        print("Move mouse to UI elements and note coordinates")
        print("Press Ctrl+C when done")
        print("Move mouse to top-left corner to emergency stop")
        print()
        
        try:
            while True:
                x, y = pyautogui.position()
                print(f"Position -> X: {x:4d}, Y: {y:4d}", end='\r')
                time.sleep(0.1)
        except KeyboardInterrupt:
            print("\n\nCalibration stopped")
    
    def extract_setup_number(self, setup_name):
        """Extract setup number from filename like BMW_M4_0001"""
        # Look for 4-digit number (0001, 0002, etc.)
        match = re.search(r'_(\d{4})$', setup_name)
        if match:
            return int(match.group(1))
        
        # Fallback: look for any number at the end
        match = re.search(r'(\d+)$', setup_name)
        if match:
            return int(match.group(1))
        
        return None
    
    def get_setup_click_position(self, setup_number):
        """Get the Y coordinate for clicking a specific setup"""
        ui = self.config['ui_positions']
        x = ui['setup_x_coordinate']
        
        # Setups 1-7
        if 1 <= setup_number <= 7:
            y = ui['setup_positions'][str(setup_number)]
        # Setups 8-994
        elif 8 <= setup_number <= 994:
            y = ui['setup_positions']['8_to_994']
        # Setups 995-1000
        elif 995 <= setup_number <= 1000:
            y = ui['setup_positions'][str(setup_number)]
        else:
            raise ValueError(f"Setup number {setup_number} out of range")
        
        return x, y
    
    def launch_rfactor2(self):
        """Launch rFactor 2"""
        print("\nLaunching rFactor 2...")
        exe_path = self.rfactor2_path / "Bin64" / "rFactor2.exe"
        
        if not exe_path.exists():
            raise FileNotFoundError(f"rFactor 2 not found at: {exe_path}")
        
        os.startfile(str(exe_path))
        wait_time = self.config['delays']['game_launch']
        print(f"Waiting {wait_time}s for game to load...")
        time.sleep(wait_time)
        
    def parse_result_file(self, result_file):
        """Extract lap times from rFactor 2 result XML, detect DNF"""
        try:
            tree = ET.parse(result_file)
            root = tree.getroot()
            
            # Find the Driver element
            driver = root.find('.//Driver')
            if driver is None:
                print(f"  ⚠ No driver data found in result file")
                return 'DNF'
            
            # Check finish status
            finish_status = driver.find('FinishStatus')
            if finish_status is not None:
                status_text = finish_status.text.upper()
                if 'DNF' in status_text or 'DQ' in status_text or 'DNS' in status_text or 'FINISHED NORMALLY' not in status_text:
                    print(f"  ⚠ Detected abnormal finish: {finish_status.text}")
                    return 'DNF'
            
            # Get BestLapTime
            best_lap_elem = driver.find('BestLapTime')
            if best_lap_elem is not None and best_lap_elem.text:
                try:
                    best_lap = float(best_lap_elem.text)
                    
                    # Also collect individual lap times for average
                    lap_times = []
                    for lap in driver.findall('Lap'):
                        lap_time = lap.text
                        if lap_time:
                            try:
                                lap_times.append(float(lap_time))
                            except ValueError:
                                pass
                    
                    # Return best lap and all lap times
                    return {
                        'best_lap': best_lap,
                        'lap_times': lap_times if lap_times else [best_lap]
                    }
                    
                except ValueError:
                    print(f"  ⚠ Could not parse BestLapTime: {best_lap_elem.text}")
                    return 'DNF'
            else:
                print(f"  ⚠ No BestLapTime found in result file")
                return 'DNF'
                
        except Exception as e:
            print(f"  ⚠ Error parsing result file: {e}")
            import traceback
            traceback.print_exc()
            return 'DNF'
    
    def click_garage(self):
        """Click the garage button"""
        ui = self.config['ui_positions']
        print("  Moving to garage button...")
        pyautogui.moveTo(ui['garage_button'][0], ui['garage_button'][1], duration=0.75)
        print("  Clicking garage...")
        pyautogui.click(ui['garage_button'][0], ui['garage_button'][1])
        wait_time = self.config['delays']['after_garage_click']
        print(f"  Waiting {wait_time}s for setups to load...")
        time.sleep(wait_time)
    
    def select_setup(self, setup_number):
        """Click on the setup in the list"""
        x, y = self.get_setup_click_position(setup_number)
        print(f"  Moving to setup {setup_number} at ({x}, {y})...")
        pyautogui.moveTo(x, y, duration=0.75)
        print(f"  Selecting setup {setup_number}...")
        pyautogui.click(x, y)
        time.sleep(self.config['delays']['between_clicks'])
    
    def click_load_button(self):
        """Click the load button"""
        ui = self.config['ui_positions']
        print("  Moving to load button...")
        pyautogui.moveTo(ui['load_button'][0], ui['load_button'][1], duration=0.75)
        print("  Clicking load button...")
        pyautogui.click(ui['load_button'][0], ui['load_button'][1])
        # Wait longer after load for setup to apply
        print("  Waiting for setup to load...")
        time.sleep(3)
    
    def click_drive_button(self):
        """Click the drive button to start session"""
        ui = self.config['ui_positions']
        print("  Moving to drive button...")
        pyautogui.moveTo(ui['drive_button'][0], ui['drive_button'][1], duration=0.75)
        print("  Clicking drive button...")
        pyautogui.click(ui['drive_button'][0], ui['drive_button'][1])
        print("  Drive clicked! Waiting for track to load...")
        time.sleep(self.config['delays']['after_drive_click'])
    
    def engage_ai_driver(self):
        """Press I to engage AI driver"""
        print("  Engaging AI driver (pressing 'i' key)...")
        pydirectinput.press('i')
        time.sleep(self.config['delays']['after_ai_engage'])
        print("  AI engaged!")
    
    def speed_up_simulation(self):
        """Press Ctrl+X to speed up simulation"""
        print("  Speeding up simulation (pressing Ctrl+X)...")
        pydirectinput.keyDown('ctrl')
        pydirectinput.press('x')
        pydirectinput.keyUp('ctrl')
        time.sleep(1)
        print("  Simulation sped up!")
    
    def wait_for_session(self):
        """Wait for the race session to complete"""
        duration = self.config['race_duration_seconds']
        print(f"  Waiting {duration} seconds for session to complete...")
        time.sleep(duration)
    
    def end_session(self):
        """Press ESC to end session and bring up menu"""
        print("  Ending session (pressing ESC key)...")
        pydirectinput.press('esc')
        time.sleep(0.5)
        print("  ESC pressed!")
    
    def click_return_to_menu(self):
        """Click return to menu button (handles both normal and crash menus)"""
        ui = self.config['ui_positions']
        print("  Moving to return to menu button...")
        pyautogui.moveTo(ui['return_to_menu_button'][0], ui['return_to_menu_button'][1], duration=0.75)
        time.sleep(0.5)
        print("  Clicking return to menu...")
        # Try explicit mouseDown/mouseUp
        pyautogui.mouseDown(ui['return_to_menu_button'][0], ui['return_to_menu_button'][1])
        time.sleep(0.1)
        pyautogui.mouseUp(ui['return_to_menu_button'][0], ui['return_to_menu_button'][1])
        time.sleep(1.0)
    
    def click_session_controls(self):
        """Click session controls button"""
        ui = self.config['ui_positions']
        print("  Moving to session controls button...")
        pyautogui.moveTo(ui['session_controls_button'][0], ui['session_controls_button'][1], duration=0.75)
        print("  Clicking session controls...")
        pyautogui.click(ui['session_controls_button'][0], ui['session_controls_button'][1])
        time.sleep(1.0)
    
    def restart_race(self):
        """Click restart race button to generate results file"""
        ui = self.config['ui_positions']
        print("  Moving to restart race button...")
        pyautogui.moveTo(ui['restart_race_button'][0], ui['restart_race_button'][1], duration=0.75)
        print("  Clicking restart race...")
        pyautogui.click(ui['restart_race_button'][0], ui['restart_race_button'][1])
        
        # Wait for race to restart and results file to be generated
        wait_time = self.config['delays']['after_restart_race']
        print(f"  Waiting {wait_time} seconds for restart...")
        time.sleep(wait_time)
    
    def process_setup(self, setup_file, setup_number):
        """Process a single setup file"""
        setup_name = setup_file.stem
        print(f"\n{'='*60}")
        print(f"Processing: {setup_name} (Setup #{setup_number})")
        print(f"{'='*60}")
        
        # Track result files before run
        before_files = set(self.results_folder.glob("*.xml"))
        
        try:
            # Step 1: Click garage
            self.click_garage()
            
            # Step 2: Select setup from list
            self.select_setup(setup_number)
            
            # Step 3: Click load button
            self.click_load_button()
            
            # Step 4: Click drive button (STARTS THE RACE)
            self.click_drive_button()
            
            # Step 5: Engage AI driver (AFTER race starts)
            self.engage_ai_driver()
            
            # Step 6: Speed up simulation (AFTER AI engaged)
            self.speed_up_simulation()
            
            # Step 7: Wait for session to complete
            self.wait_for_session()
            
            # Step 8: End session (ESC)
            self.end_session()
            
            # Step 9: Click return to menu (handles both normal and crash menus)
            self.click_return_to_menu()
            
            # Step 10: Click session controls
            self.click_session_controls()
            
            # Step 11: Restart race (generates results file)
            self.restart_race()
            
            # Wait a moment for file to be written
            time.sleep(2)
            
            # Find new result file
            after_files = set(self.results_folder.glob("*.xml"))
            new_files = after_files - before_files
            
            if new_files:
                result_file = list(new_files)[0]
                result = self.parse_result_file(result_file)
                
                # Handle DNF case
                if result == 'DNF':
                    self.data.append({
                        'Setup Number': setup_number,
                        'Setup Name': setup_name,
                        'Best Lap (s)': 'DNF',
                        'Average Lap (s)': 'DNF',
                        'Total Laps': 0,
                        'Timestamp': datetime.now().isoformat(),
                        'Result File': result_file.name
                    })
                    print(f"  ⚠ DNF recorded")
                    return True
                
                # Normal case with lap times
                if result and isinstance(result, dict):
                    best_lap = result['best_lap']
                    lap_times = result['lap_times']
                    avg_lap = sum(lap_times) / len(lap_times) if lap_times else best_lap
                    
                    self.data.append({
                        'Setup Number': setup_number,
                        'Setup Name': setup_name,
                        'Best Lap (s)': round(best_lap, 3),
                        'Average Lap (s)': round(avg_lap, 3),
                        'Total Laps': len(lap_times),
                        'Timestamp': datetime.now().isoformat(),
                        'Result File': result_file.name
                    })
                    
                    print(f"  ✓ Best lap: {best_lap:.3f}s")
                    print(f"  ✓ Avg lap: {avg_lap:.3f}s")
                    print(f"  ✓ Total laps: {len(lap_times)}")
                    return True
                else:
                    print("  ⚠ WARNING: Could not parse result file")
                    return False
            else:
                print("  ⚠ WARNING: No result file generated")
                return False
                
        except Exception as e:
            print(f"  ✗ ERROR: {e}")
            import traceback
            traceback.print_exc()
            return False
    
    def save_results(self):
        """Save collected data to Excel"""
        if not self.data:
            print("No data to save")
            return
        
        # Create new dataframe from current run
        new_df = pd.DataFrame(self.data)
        
        # Check if Excel file already exists
        if self.output_file.exists():
            try:
                # Read existing data
                existing_df = pd.read_excel(self.output_file)
                
                # Combine existing and new data
                # Remove duplicates based on Setup Number (keep new data)
                combined_df = pd.concat([existing_df, new_df], ignore_index=True)
                combined_df = combined_df.drop_duplicates(subset=['Setup Number'], keep='last')
                
                df = combined_df
                print(f"\n✓ Updated existing results file")
            except Exception as e:
                print(f"  ⚠ Warning: Could not read existing file, creating new one: {e}")
                df = new_df
        else:
            df = new_df
            print(f"\n✓ Created new results file")
        
        # Sort by setup number
        df = df.sort_values('Setup Number')
        
        # Try to save with retries in case file is locked
        max_retries = 5
        for attempt in range(max_retries):
            try:
                df.to_excel(self.output_file, index=False)
                break  # Success!
            except PermissionError:
                if attempt < max_retries - 1:
                    print(f"  ⚠ File is locked, retrying in 2 seconds... (Attempt {attempt + 1}/{max_retries})")
                    time.sleep(2)
                else:
                    print(f"\n  ✗ ERROR: Cannot save - file is locked!")
                    print(f"  Please close Excel and any programs using: {self.output_file}")
                    print(f"  Data is saved in memory and will retry at next checkpoint.")
                    return
        
        print(f"  Saved to: {self.output_file}")
        print(f"  Total setups in file: {len(df)}")
        print(f"  Setups from this run: {len(new_df)}")
        
        # Filter out DNFs for statistics
        df_valid = df[df['Best Lap (s)'] != 'DNF'].copy()
        df_valid['Best Lap (s)'] = pd.to_numeric(df_valid['Best Lap (s)'])
        
        if len(df_valid) > 0:
            fastest_idx = df_valid['Best Lap (s)'].idxmin()
            slowest_lap = df_valid['Best Lap (s)'].max()
            fastest_lap = df_valid['Best Lap (s)'].min()
            fastest_setup = df_valid.loc[fastest_idx, 'Setup Number']
            
            print(f"  Fastest lap: {fastest_lap:.3f}s (Setup {fastest_setup})")
            print(f"  Slowest lap: {slowest_lap:.3f}s")
        
        # Count DNFs
        dnf_count = len(df[df['Best Lap (s)'] == 'DNF'])
        if dnf_count > 0:
            print(f"  DNFs: {dnf_count}")
        
    def run(self, start_index=0, max_setups=None):
        """Main automation loop"""
        setup_files = sorted(self.setup_folder.glob("BMW_M4_*.svm"))
        
        if not setup_files:
            print("ERROR: No BMW_M4_*.svm files found in setup folder!")
            print(f"Checked: {self.setup_folder}")
            return
        
        print(f"\nFound {len(setup_files)} setup files")
        
        # Apply filters
        if start_index > 0:
            setup_files = setup_files[start_index:]
            print(f"Starting from index {start_index}")
        
        if max_setups:
            setup_files = setup_files[:max_setups]
            print(f"Processing maximum {max_setups} setups")
        
        print(f"\nSetups to process:")
        for i, sf in enumerate(setup_files[:10]):  # Show first 10
            setup_num = self.extract_setup_number(sf.stem)
            print(f"  {i+1}. {sf.stem} (Setup #{setup_num})")
        if len(setup_files) > 10:
            print(f"  ... and {len(setup_files) - 10} more")
        
        # Launch game once
        self.launch_rfactor2()
        
        print("\n⚠ IMPORTANT: Make sure rFactor 2 is at the 'Start Racing!' screen")
        print("⚠ To safely abort at any time: Press Ctrl+C in this window")
        print("   (Progress will be saved automatically)")
        print("\nPress Enter when ready to begin automation...")
        input()
        
        # Process each setup
        success_count = 0
        for i, setup_file in enumerate(setup_files):
            setup_number = self.extract_setup_number(setup_file.stem)
            if setup_number is None:
                print(f"⚠ Skipping {setup_file.name} - couldn't extract setup number")
                continue
            
            actual_index = i + start_index
            print(f"\n{'='*60}")
            print(f"Progress: {i+1}/{len(setup_files)} | Setup File: {setup_file.stem} | Setup Number: {setup_number}")
            print(f"{'='*60}")
            
            try:
                success = self.process_setup(setup_file, setup_number)
                if success:
                    success_count += 1
                
                # Save progress periodically
                if (i + 1) % 10 == 0:
                    self.save_results()
                    print(f"\n→ Checkpoint: Saved progress ({success_count} successful)")
                    
            except KeyboardInterrupt:
                print("\n\n⚠ Interrupted by user!")
                self.save_results()
                print(f"\nProcessed {i+1} setups before interruption")
                return
            except Exception as e:
                print(f"✗ CRITICAL ERROR: {e}")
                import traceback
                traceback.print_exc()
                self.save_results()
                continue
        
        # Final save
        self.save_results()
        print("\n" + "="*60)
        print("✓ AUTOMATION COMPLETE!")
        print("="*60)
        print(f"Successful: {success_count}/{len(setup_files)}")

def main():
    print("="*60)
    print("rFactor 2 Setup Automation")
    print("="*60)
    print()
    
    # Check if config exists
    if not Path('config.json').exists():
        print("ERROR: config.json not found!")
        print("Please create config.json with your settings")
        return
    
    automator = RFactor2Automator('config.json')
    
    # Menu
    print("\nOptions:")
    print("  1. Calibrate UI positions")
    print("  2. Test run (first 5 setups)")
    print("  3. Run automation (all 1000 setups)")
    print("  4. Resume from specific setup number")
    print()
    
    choice = input("Select option (1-4): ").strip()
    
    if choice == '1':
        automator.calibrate_ui()
    elif choice == '2':
        print("\nStarting test run with first 5 setups...")
        print("Make sure rFactor 2 is ready!")
        automator.run(max_setups=5)
    elif choice == '3':
        confirm = input("\nThis will process ALL 1000 setups (~4.5 hours). Continue? (yes/no): ")
        if confirm.lower() == 'yes':
            automator.run()
        else:
            print("Cancelled")
    elif choice == '4':
        start_num = int(input("Start from setup number (1-1000): "))
        automator.run(start_index=start_num-1)
    else:
        print("Invalid option")

if __name__ == "__main__":
    main()