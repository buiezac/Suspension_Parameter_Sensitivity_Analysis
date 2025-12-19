% rFactor 2 Setup Generator Function

baseDirectory = 'C:\Program Files (x86)\Steam\steamapps\common\rFactor 2\UserData\player\Settings\Belgiangp_1966';
results = table();
resultsDirectory = 'C:\Users\Zach\OneDrive\Desktop\InputSetupFolder';
for i = 1:1000
    % to generate svm's for BMW M4 Class 1 at Belgium 

    outFile = fullfile(baseDirectory, sprintf('BMW_M4_%04d.svm', i));

    % [GENERAL]
    Symmetric = 1;
    CGRearSetting = [linspace(0,40,41)];
    
    
    % [SUSPENSION]
    FrontAntiSwaySetting = [linspace(0,20,21)];   
    RearAntiSwaySetting  = [linspace(0,20,21)];
    
    FrontToeInSetting    = [linspace(0,32,33)];
    RearToeInSetting     = [linspace(0,32,33)];

    % [CONTROLS] 
    RearBrakeSetting = [linspace(0,51,52)];

    % [FRONTLEFT]
    CamberSettingFL = [linspace(0,80,81)];
    PressureSettingFL = [linspace(0,80,81)];
    SpringSettingFL = [linspace(0,9,10)];
    RideHeightSettingFL = [linspace(0,40,41)];
    SlowBumpSettingFL = [linspace(0,11,12)];
    FastBumpSettingFL = [linspace(0,11,12)];
    SlowReboundSettingFL = [linspace(0,11,12)];
    FastReboundSettingFL = [linspace(0,11,12)];
    
    % [FRONTRIGHT]
    CamberSettingFR = [linspace(0,80,81)];
    PressureSettingFR = [linspace(0,80,81)];
    SpringSettingFR = [linspace(0,9,10)];
    RideHeightSettingFR = [linspace(0,40,41)];
    SlowBumpSettingFR = [linspace(0,11,12)];
    FastBumpSettingFR = [linspace(0,11,12)];
    SlowReboundSettingFR = [linspace(0,11,12)];
    FastReboundSettingFR = [linspace(0,11,12)];
    
    % [REARLEFT]
    CamberSettingRL = [linspace(0,80,81)];
    PressureSettingRL = [linspace(0,80,81)];
    SpringSettingRL = [linspace(0,9,10)];
    RideHeightSettingRL = [linspace(0,40,41)];
    SlowBumpSettingRL = [linspace(0,11,12)];
    FastBumpSettingRL = [linspace(0,11,12)];
    SlowReboundSettingRL = [linspace(0,11,12)];
    FastReboundSettingRL = [linspace(0,11,12)];
    
    % [REARRIGHT]
    CamberSettingRR = [linspace(0,80,81)];
    PressureSettingRR = [linspace(0,80,81)];
    SpringSettingRR = [linspace(0,9,10)];
    RideHeightSettingRR = [linspace(0,40,41)];
    SlowBumpSettingRR = [linspace(0,11,12)];
    FastBumpSettingRR = [linspace(0,11,12)];
    SlowReboundSettingRR = [linspace(0,11,12)];
    FastReboundSettingRR = [linspace(0,11,12)];
    
    % [BASIC]
    Downforce = 0.5;
    Balance = 0.5;
    Ride = 0.5;
    Gearing = 0.5;
    Custom = 1;

    rng('shuffle');

    % [GENERAL]
    CGRearSetting_val        = CGRearSetting(       randi(numel(CGRearSetting))       );

    % [SUSPENSION]
    FrontAntiSwaySetting_val = FrontAntiSwaySetting(randi(numel(FrontAntiSwaySetting)));
    RearAntiSwaySetting_val  = RearAntiSwaySetting( randi(numel(RearAntiSwaySetting)) );

    FrontToeInSetting_val    = FrontToeInSetting(   randi(numel(FrontToeInSetting))   );
    RearToeInSetting_val     = RearToeInSetting(    randi(numel(RearToeInSetting))    );

    % [CONTROLS]
    RearBrakeSetting_val     = RearBrakeSetting(    randi(numel(RearBrakeSetting))    );

    % [FRONTLEFT]
    CamberSettingFL_val      = CamberSettingFL(     randi(numel(CamberSettingFL))     );
    PressureSettingFL_val    = PressureSettingFL(   randi(numel(PressureSettingFL))   );
    SpringSettingFL_val      = SpringSettingFL(     randi(numel(SpringSettingFL))     );
    RideHeightSettingFL_val  = RideHeightSettingFL( randi(numel(RideHeightSettingFL)) );
    SlowBumpSettingFL_val    = SlowBumpSettingFL(   randi(numel(SlowBumpSettingFL))   );
    FastBumpSettingFL_val    = FastBumpSettingFL(   randi(numel(FastBumpSettingFL))   );
    SlowReboundSettingFL_val = SlowReboundSettingFL(randi(numel(SlowReboundSettingFL)));
    FastReboundSettingFL_val = FastReboundSettingFL(randi(numel(FastReboundSettingFL)));

    % [FRONTRIGHT]
    CamberSettingFR_val      = CamberSettingFR(     randi(numel(CamberSettingFR))     );
    PressureSettingFR_val    = PressureSettingFR(   randi(numel(PressureSettingFR))   );
    SpringSettingFR_val      = SpringSettingFR(     randi(numel(SpringSettingFR))     );
    RideHeightSettingFR_val  = RideHeightSettingFR( randi(numel(RideHeightSettingFR)) );
    SlowBumpSettingFR_val    = SlowBumpSettingFR(   randi(numel(SlowBumpSettingFR))   );
    FastBumpSettingFR_val    = FastBumpSettingFR(   randi(numel(FastBumpSettingFR))   );
    SlowReboundSettingFR_val = SlowReboundSettingFR(randi(numel(SlowReboundSettingFR)));
    FastReboundSettingFR_val = FastReboundSettingFR(randi(numel(FastReboundSettingFR)));

    % [REARLEFT]
    CamberSettingRL_val      = CamberSettingRL(     randi(numel(CamberSettingRL))     );
    PressureSettingRL_val    = PressureSettingRL(   randi(numel(PressureSettingRL))   );
    SpringSettingRL_val      = SpringSettingRL(     randi(numel(SpringSettingRL))     );
    RideHeightSettingRL_val  = RideHeightSettingRL( randi(numel(RideHeightSettingRL)) );
    SlowBumpSettingRL_val    = SlowBumpSettingRL(   randi(numel(SlowBumpSettingRL))   );
    FastBumpSettingRL_val    = FastBumpSettingRL(   randi(numel(FastBumpSettingRL))   );
    SlowReboundSettingRL_val = SlowReboundSettingRL(randi(numel(SlowReboundSettingRL)));
    FastReboundSettingRL_val = FastReboundSettingRL(randi(numel(FastReboundSettingRL)));

    % [REARRIGHT]
    CamberSettingRR_val      = CamberSettingRR(     randi(numel(CamberSettingRR))     );
    PressureSettingRR_val    = PressureSettingRR(   randi(numel(PressureSettingRR))   );
    SpringSettingRR_val      = SpringSettingRR(     randi(numel(SpringSettingRR))     );
    RideHeightSettingRR_val  = RideHeightSettingRR( randi(numel(RideHeightSettingRR)) );
    SlowBumpSettingRR_val    = SlowBumpSettingRR(   randi(numel(SlowBumpSettingRR))   );
    FastBumpSettingRR_val    = FastBumpSettingRR(   randi(numel(FastBumpSettingRR))   );
    SlowReboundSettingRR_val = SlowReboundSettingRR(randi(numel(SlowReboundSettingRR)));
    FastReboundSettingRR_val = FastReboundSettingRR(randi(numel(FastReboundSettingRR)));
    
    % Store input parameters 
    setupName = sprintf('BMW_M4_%04d.svm', i);

    ParametersI = table( ...
    i, {setupName}, ...
    CGRearSetting_val, ...
    FrontAntiSwaySetting_val, RearAntiSwaySetting_val, ...
    FrontToeInSetting_val,  RearToeInSetting_val, ...
    CamberSettingFL_val,PressureSettingFL_val, ...
    CamberSettingRL_val,SpringSettingFL_val, ...
    RearBrakeSetting_val,RideHeightSettingFL_val, ...
    SlowBumpSettingFL_val,FastBumpSettingFL_val,...
    SlowReboundSettingFL_val,FastReboundSettingFL_val, ...
    PressureSettingRL_val,SpringSettingRL_val, ...
    RideHeightSettingRL_val,SlowBumpSettingRL_val,FastBumpSettingRL_val, ...
    SlowReboundSettingRL_val,FastReboundSettingRL_val,...
    'VariableNames', { ...
        'Index','SetupFile', ...
        'WeightDistribution', ...
        'FrontARB','RearARB', ...
        'FrontToe','RearToe', ...
        'CamberFront','PressureFront', ...
        'CamberRear','SpringStiffnessFront', ...
        'BrakeDistribution','FrontRideHeight','FrontSlowBump','FrontFastBump', ...
        'FrontSlowRebound','FrontFastRebound','PressureRear','SpringStiffnessRear', ...
        'RearRideHeight','RearSlowBump','RearFastBump','RearSlowRebound', ...
        'RearFastRebound'...
    });
    
    results = [results; ParametersI];
    writetable(results, fullfile(resultsDirectory, 'rf2_setup_inputs.xlsx'));

    
    % Open file
    fid = fopen(outFile,'w');
    if fid == -1
        error('Could not open output file: %s', outFile);
    end

    % File Write
    fprintf(fid,'VehicleClassSetting="BMW_M4_Class_1_2021"\n');
    fprintf(fid,'UpgradeSetting=(0,0,0,0)\n');
    fprintf(fid,'//VEH=C:\\Program Files (x86)\\Steam\\steamapps\\common\\rFactor 2\\Installed\\Vehicles\\BMW_M4_Class1_2021\\1.07\\BMW_M4_CLA57E6555D.VEH\n');
    fprintf(fid,'//UpgradeClass=\n');
    fprintf(fid,'//Note: settings commented out if using the default\n');
    fprintf(fid,'\n');
    
    % [GENERAL]
    fprintf(fid,'[GENERAL]\n');
    fprintf(fid,'Notes=""\n');
    fprintf(fid,'Symmetric=%d\n', Symmetric);
    fprintf(fid,'//CGHeightSetting=0//Non-adjustable\n');
    fprintf(fid,'//CGRightSetting=0//Non-adjustable\n');
    fprintf(fid,'CGRearSetting=%d\n', CGRearSetting_val);
    fprintf(fid,'//WedgeSetting=0//N/A\n');
    fprintf(fid,'//FrontTireCompoundSetting=0//Dry\n');
    fprintf(fid,'//RearTireCompoundSetting=0//Dry\n');
    fprintf(fid,'//FuelSetting=49//50L (8laps)\n');
    fprintf(fid,'//NumPitstopsSetting=0//0\n');
    fprintf(fid,'//Pitstop1Setting=0//N/A\n');
    fprintf(fid,'//Pitstop2Setting=0//N/A\n');
    fprintf(fid,'//Pitstop3Setting=0//N/A\n');
    fprintf(fid,'\n');

    fprintf(fid,'[LEFTFENDER]\n');
    fprintf(fid,'//FenderFlareSetting=0//Standard\n');
    fprintf(fid,'\n');

    fprintf(fid,'[RIGHTFENDER]\n');
    fprintf(fid,'//FenderFlareSetting=0//Standard\n');
    fprintf(fid,'\n');

    fprintf(fid,'[FRONTWING]\n');
    fprintf(fid,'//FWSetting=0//Standard\n');
    fprintf(fid,'\n');

    fprintf(fid,'[REARWING]\n');
    fprintf(fid,'//RWSetting=27//P28\n');
    fprintf(fid,'\n');

    fprintf(fid,'[BODYAERO]\n');
    fprintf(fid,'//WaterRadiatorSetting=10//28%%\n');
    fprintf(fid,'//OilRadiatorSetting=0//\n');
    fprintf(fid,'//BrakeDuctSetting=2//66%%\n');
    fprintf(fid,'//BrakeDuctRearSetting=0//1\n');
    fprintf(fid,'\n');

    % [SUSPENSION]
    fprintf(fid,'[SUSPENSION]\n');
    fprintf(fid,'//FrontWheelTrackSetting=0//Non-adjustable\n');
    fprintf(fid,'//RearWheelTrackSetting=0//Non-adjustable\n');
    
    fprintf(fid,'FrontAntiSwaySetting=%d\n', FrontAntiSwaySetting_val);
    fprintf(fid,'RearAntiSwaySetting=%d\n', RearAntiSwaySetting_val);
    fprintf(fid,'FrontToeInSetting=%d\n', FrontToeInSetting_val);
    fprintf(fid,'FrontToeOffsetSetting=0//N/A\n');
    fprintf(fid,'RearToeInSetting=%d\n', RearToeInSetting_val);
    
    fprintf(fid,'RearToeOffsetSetting=0//N/A\n');
    fprintf(fid,'//LeftCasterSetting=0//Non-adjustable\n');
    fprintf(fid,'//RightCasterSetting=0//Non-adjustable\n');
    fprintf(fid,'//LeftTrackBarSetting=0//N/A\n');
    fprintf(fid,'//RightTrackBarSetting=0//N/A\n');
    fprintf(fid,'//Front3rdPackerSetting=0//N/A\n');
    fprintf(fid,'//Front3rdSpringSetting=0//Detached\n');
    fprintf(fid,'//Front3rdTenderSpringSetting=0//Detached\n');
    fprintf(fid,'//Front3rdTenderTravelSetting=0//Detached\n');
    fprintf(fid,'//Front3rdSlowBumpSetting=0//1\n');
    fprintf(fid,'//Front3rdFastBumpSetting=0//1\n');
    fprintf(fid,'//Front3rdSlowReboundSetting=0//1\n');
    fprintf(fid,'//Front3rdFastReboundSetting=0//1\n');
    fprintf(fid,'//Rear3rdPackerSetting=0//N/A\n');
    fprintf(fid,'//Rear3rdSpringSetting=0//Detached\n');
    fprintf(fid,'//Rear3rdTenderSpringSetting=0//Detached\n');
    fprintf(fid,'//Rear3rdTenderTravelSetting=0//Detached\n');
    fprintf(fid,'//Rear3rdSlowBumpSetting=0//1\n');
    fprintf(fid,'//Rear3rdFastBumpSetting=0//1\n');
    fprintf(fid,'//Rear3rdSlowReboundSetting=0//1\n');
    fprintf(fid,'//Rear3rdFastReboundSetting=0//1\n');
    fprintf(fid,'//ChassisAdj00Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj01Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj02Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj03Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj04Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj05Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj06Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj07Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj08Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj09Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj10Setting=0//N/A\n');
    fprintf(fid,'//ChassisAdj11Setting=0//N/A\n');
    fprintf(fid,'\n');

    % [CONTROLS]
    fprintf(fid,'[CONTROLS]\n');
    fprintf(fid,'//SteerLockSetting=5//441  (18.5 )\n');
    fprintf(fid,'RearBrakeSetting=%d\n', RearBrakeSetting_val);
    fprintf(fid,'//BrakePressureSetting=60//100 kgf (83%%)\n');
    fprintf(fid,'//HandfrontbrakePressSetting=0//N/A\n');
    fprintf(fid,'//HandbrakePressSetting=0//N/A\n');
    fprintf(fid,'//TCSetting=0//N/A\n');
    fprintf(fid,'//ABSSetting=0//N/A\n');
    fprintf(fid,'//TractionControlMapSetting=0//N/A\n');
    fprintf(fid,'//TCPowerCutMapSetting=0//0\n');
    fprintf(fid,'//TCSlipAngleMapSetting=0//0\n');
    fprintf(fid,'//AntilockBrakeSystemMapSetting=0//N/A\n');
    fprintf(fid,'\n');

    % [ENGINE]
    fprintf(fid,'[ENGINE]\n');
    fprintf(fid,'//RevLimitSetting=0//9,500\n');
    fprintf(fid,'//EngineBoostSetting=0//1\n');
    fprintf(fid,'//RegenerationMapSetting=0//0%%\n');
    fprintf(fid,'//ElectricMotorMapSetting=0//0\n');
    fprintf(fid,'//Push2PassMapSetting=0//0\n');
    fprintf(fid,'//EngineMixtureSetting=3//Qualification\n');
    fprintf(fid,'//EngineBrakingMapSetting=0//0\n');
    fprintf(fid,'\n');

    % [DRIVELINE]
    fprintf(fid,'[DRIVELINE]\n');
    fprintf(fid,'//FinalDriveSetting=5//4.56:1\n');
    fprintf(fid,'//ReverseSetting=0//Fixed\n');
    fprintf(fid,'Gear1Setting=0//Fixed\n');
    fprintf(fid,'Gear2Setting=0//Fixed\n');
    fprintf(fid,'Gear3Setting=0//Fixed\n');
    fprintf(fid,'Gear4Setting=0//Fixed\n');
    fprintf(fid,'Gear5Setting=0//Fixed\n');
    fprintf(fid,'Gear6Setting=0//Fixed\n');
    fprintf(fid,'//RatioSetSetting=0//N/A\n');
    fprintf(fid,'//DiffPumpSetting=0//0%%\n');
    fprintf(fid,'//DiffPowerSetting=3//FF2-45 \n');
    fprintf(fid,'//DiffCoastSetting=4//FF4-45 \n');
    fprintf(fid,'//DiffPreloadSetting=85//85 Nm\n');
    fprintf(fid,'//RearSplitSetting=0//RWD\n');
    fprintf(fid,'//GearAutoUpShiftSetting=0//Off\n');
    fprintf(fid,'//GearAutoDownShiftSetting=0//Off\n');
    fprintf(fid,'\n');

    % [FRONTLEFT]
    fprintf(fid,'[FRONTLEFT]\n');
    fprintf(fid,'CamberSetting=%d\n', CamberSettingFL_val);
    fprintf(fid,'PressureSetting=%d\n', PressureSettingFL_val);
    fprintf(fid,'PackerSetting=19//1.9 cm\n');
    fprintf(fid,'SpringSetting=%d\n', SpringSettingFL_val);
    fprintf(fid,'TenderSpringSetting=0//Detached\n');
    fprintf(fid,'TenderTravelSetting=0//Detached\n');
    fprintf(fid,'SpringRubberSetting=0//Detached\n');
    fprintf(fid,'RideHeightSetting=%d\n',  RideHeightSettingFL_val);
    fprintf(fid,'SlowBumpSetting=%d\n', SlowBumpSettingFL_val);
    fprintf(fid,'FastBumpSetting=%d\n', FastBumpSettingFL_val);
    fprintf(fid,'SlowReboundSetting=%d\n', SlowReboundSettingFL_val);
    fprintf(fid,'FastReboundSetting=%d\n', FastReboundSettingFL_val);
    fprintf(fid,'//BrakeDiscSetting=0\n');
    fprintf(fid,'//BrakePadSetting=0\n');
    fprintf(fid,'\n');

    % [FRONTRIGHT]
    fprintf(fid,'[FRONTRIGHT]\n');
    fprintf(fid,'CamberSetting=%d\n', CamberSettingFL_val);
    fprintf(fid,'PressureSetting=%d\n', PressureSettingFL_val);
    fprintf(fid,'PackerSetting=19//1.9 cm\n');
    fprintf(fid,'SpringSetting=%d\n', SpringSettingFL_val);
    fprintf(fid,'TenderSpringSetting=0//Detached\n');
    fprintf(fid,'TenderTravelSetting=0//Detached\n');
    fprintf(fid,'SpringRubberSetting=0//Detached\n');
    fprintf(fid,'RideHeightSetting=%d\n', RideHeightSettingFL_val);
    fprintf(fid,'SlowBumpSetting=%d\n', SlowBumpSettingFL_val);
    fprintf(fid,'FastBumpSetting=%d\n', FastBumpSettingFL_val);
    fprintf(fid,'SlowReboundSetting=%d\n', SlowReboundSettingFL_val);
    fprintf(fid,'FastReboundSetting=%d\n', FastReboundSettingFL_val);
    fprintf(fid,'//BrakeDiscSetting=0\n');
    fprintf(fid,'//BrakePadSetting=0//1\n');
    fprintf(fid,'\n');

    % [REARLEFT]
    fprintf(fid,'[REARLEFT]\n');
    fprintf(fid,'CamberSetting=%d\n', CamberSettingRL_val);
    fprintf(fid,'PressureSetting=%d\n', PressureSettingRL_val);
    fprintf(fid,'PackerSetting=0//0.0 cm\n');
    fprintf(fid,'SpringSetting=%d\n', SpringSettingRL_val);
    fprintf(fid,'TenderSpringSetting=0//Detached\n');
    fprintf(fid,'TenderTravelSetting=0//Detached\n');
    fprintf(fid,'SpringRubberSetting=0//Detached\n');
    fprintf(fid,'RideHeightSetting=%d\n', RideHeightSettingRL_val);
    fprintf(fid,'SlowBumpSetting=%d\n', SlowBumpSettingRL_val);
    fprintf(fid,'FastBumpSetting=%d\n', FastBumpSettingRL_val);
    fprintf(fid,'SlowReboundSetting=%d\n', SlowReboundSettingRL_val);
    fprintf(fid,'FastReboundSetting=%d\n', FastReboundSettingRL_val);
    fprintf(fid,'//BrakeDiscSetting=0//3.50 cm\n');
    fprintf(fid,'//BrakePadSetting=0//1\n');
    fprintf(fid,'\n');

    % [REARRIGHT]
    fprintf(fid,'[REARRIGHT]\n');
    fprintf(fid,'CamberSetting=%d\n', CamberSettingRL_val);
    fprintf(fid,'PressureSetting=%d\n', PressureSettingRL_val);
    fprintf(fid,'PackerSetting=0//0.0 cm\n');
    fprintf(fid,'SpringSetting=%d\n', SpringSettingRL_val);
    fprintf(fid,'TenderSpringSetting=0//Detached\n');
    fprintf(fid,'TenderTravelSetting=0//Detached\n');
    fprintf(fid,'SpringRubberSetting=0//Detached\n');
    fprintf(fid,'RideHeightSetting=%d\n', RideHeightSettingRL_val);
    fprintf(fid,'SlowBumpSetting=%d\n', SlowBumpSettingRL_val);
    fprintf(fid,'FastBumpSetting=%d\n', FastBumpSettingRL_val);
    fprintf(fid,'SlowReboundSetting=%d\n', SlowReboundSettingRL_val);
    fprintf(fid,'FastReboundSetting=%d\n', FastReboundSettingRL_val);
    fprintf(fid,'//BrakeDiscSetting=0//3.50 cm\n');
    fprintf(fid,'//BrakePadSetting=0\n');
    fprintf(fid,'\n');

    % [BASIC]
    fprintf(fid,'[BASIC]\n');
    fprintf(fid,'Downforce=%.6f\n', Downforce);
    fprintf(fid,'Balance=%.6f\n', Balance);
    fprintf(fid,'Ride=%.6f\n', Ride);
    fprintf(fid,'Gearing=%.6f\n', Gearing);
    fprintf(fid,'Custom=%d\n', Custom);

    fclose(fid);
    fprintf('Wrote setup file: %s\n', outFile);
end
