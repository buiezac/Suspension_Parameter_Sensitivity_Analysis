% Suspension Parameter Sensitivity/Regression Analysis

%% Load Data

varNames = readcell('rf2_setup_data.xlsx','Range','C1:X1'); % Category names 

params = readmatrix('rf2_setup_data.xlsx','Range','C2:X1001'); % suspension parameters
laptimes = readmatrix('rf2_setup_data.xlsx', 'Range','Y2:Y1001');

%% Filter out DNF's
validIdx = ~isnan(laptimes) & laptimes > 0;
params = params(validIdx,:);
laptimes = laptimes(validIdx);
N = size(params,1);  % number of setups

%% Filter Outliers 
outlierIdx = laptimes <= 199;
nOutliers = sum(~outlierIdx);
params = params(outlierIdx,:);
laptimes = laptimes(outlierIdx);

fprintf('Filtered data: %d valid setups, %d outliers removed (>199s)\n', sum(outlierIdx), nOutliers);

N = size(params,1);  % number of setups

%% Normalize
paramNorm = normalize(params,'range'); % [0 1]

%% PCA 
[coeff, score, latent, ~, exp] = pca(paramNorm);

% Variance explained
figure(1);
plot(cumsum(exp),'o-');
xlabel('Number of Principal Components');
ylabel('Percentage Variance Explained');
title('Number of PCs vs. Variance Explained');
grid on;
yline(95, 'r--', '95% threshold');

numComp = find(cumsum(exp) >= 95,1);
fprintf('Using %d components (%.1f%% variance)\n', numComp, cumsum(exp(numComp)));

paramsPCA = score(:, 1:numComp);

%% Split

split_ratios = [0.8 0.2];  % [train  test]   (tune)

rng(40);

idx = randperm(N);

nTrain = floor(split_ratios(1)*N);
nTest = N - nTrain;

idxTrain = idx(1:nTrain);
idxTest  = idx(nTrain+1 : end);

inTrain = paramsPCA(idxTrain, :);  % Training data
outTrain = laptimes(idxTrain);

inTest = paramsPCA(idxTest, :);   % Testing data
outTest = laptimes(idxTest);

%% Random Forest Regression 

numTrees = 500;  % TUNE
minLeaf = 5;   % TUNE 

pcaVarNames = arrayfun(@(x) sprintf('PC%d',x), 1:numComp, 'UniformOutput', false);
randFmodel = TreeBagger(numTrees, inTrain, outTrain, ...
    'Method','regression', 'MinLeafSize',minLeaf,...
    'OOBPrediction','on','OOBPredictorImportance','on',...
    'PredictorNames',pcaVarNames);

%% Visualize: OOB error vs. number of trees

figure(2);
oobE = oobError(randFmodel);
plot(oobE);
grid on;
xlabel('Number of Trees');
ylabel('OOB MSE');
title('OOB Error vs. Number of Trees');

%% Testing 

outPred = predict(randFmodel, inTest);

modelRMSE = sqrt(mean((outPred - outTest).^2));  % Metrics
modelR2 = 1 - sum((outPred - outTest).^2) / sum((outTest - mean(outTest)).^2);

fprintf('\nTEST performance:\n');
fprintf('  RMSE = %.4f sec\n', modelRMSE);
fprintf('  R^2  = %.4f\n', modelR2);

%% Visualize: Predicted vs. Actual

figure(3);
scatter(outTest,outPred,40,'filled');
grid on;
xlabel('Actual Laptime');
ylabel('Predicted Laptime');
title('Actual vs. Predicted Laptimes');

%% Feature Importance ( maps PCA importance back to original features )

pcaImp = randFmodel.OOBPermutedPredictorDeltaError;

origImp =  zeros(1, length(varNames)); % weighted original features to pc importance
for i = 1:numComp
    origImp = origImp + abs(coeff(:,i))' * pcaImp(i);
end

origImpPct = 100 * origImp / sum(origImp); % percentages

[sortedImp, idxImp] = sort(origImp, 'descend');
sortedImpPct = origImpPct(idxImp);
sortedCats = varNames(idxImp);


fprintf('\n=== PARAMETER CONTRIBUTION TO EXPLAINED VARIANCE ===\n');
fprintf('Total explained variance (R²): %.1f%%\n', modelR2 * 100);
fprintf('\nRelative contribution of each parameter:\n');
for i = 1:length(sortedCats)
    fprintf('%20s: %5.1f%%\n', ...
        sortedCats{i}, sortedImpPct(i));
end

% Top 3 parameters
fprintf('\nTop 3 most influential parameters:\n');
for i = 1:min(3, length(sortedCats))
    fprintf('  %d. %s (%.1f%% of explained variance)\n', ...
        i, sortedCats{i}, sortedImpPct(i));
end


figure(4);
bar(sortedImp);
set(gca, 'XTick', 1:numel(sortedImp), 'XTickLabel', sortedCats, ...
    'XTickLabelRotation', 45);
grid on;
ylabel('Weighted Feature Importance');
title('Random Forest Feature Importance');


%% Bootstrap Feature Importance Confidence Intervals
nBootstrap = 100;
bootImp = zeros(nBootstrap, length(varNames));

fprintf('\nCalculating bootstrap confidence intervals...\n');
for b = 1:nBootstrap
    % Resample with replacement
    bootIdx = randsample(nTrain, nTrain, true);
    inTrainBoot = inTrain(bootIdx, :);
    outTrainBoot = outTrain(bootIdx);
    
    % Train model
    modelBoot = TreeBagger(50, inTrainBoot, outTrainBoot, ...
        'Method','regression', 'MinLeafSize',minLeaf, ...
        'OOBPrediction','on','OOBPredictorImportance','on');
    
    pcImpBoot = modelBoot.OOBPermutedPredictorDeltaError;
    
    % Map to original features
    origImpBoot = zeros(1, length(varNames));
    for i = 1:numComp
        origImpBoot = origImpBoot + abs(coeff(:,i))' * pcImpBoot(i);
    end
    
    bootImp(b, :) = 100 * origImpBoot / sum(origImpBoot);
end

%% Confidence intervals
ciLower = prctile(bootImp, 2.5, 1);  % 2.5th percentile
ciUpper = prctile(bootImp, 97.5, 1); % 97.5th percentile
ciWidth = ciUpper - ciLower;

fprintf('\n=== FEATURE IMPORTANCE WITH 95%% CONFIDENCE INTERVALS ===\n');
[~, sortIdx] = sort(mean(bootImp, 1), 'descend');
for i = 1:length(varNames)
    idx = sortIdx(i);
    fprintf('%25s: %5.1f%% [%5.1f%%, %5.1f%%] (±%.1f%%)\n', ...
        varNames{idx}, mean(bootImp(:,idx)), ...
        ciLower(idx), ciUpper(idx), ciWidth(idx)/2);
end

%% Stratification Test (top 5 vs. bottom 5)

[bootMeans, bootSortIdx] = sort(mean(bootImp, 1), 'descend');

topIndices = bootSortIdx(1:5);  % Top 5 parameters
bottomIndices = bootSortIdx(end-4:end);  % Bottom 5 parameters

topMean = mean(bootImp(:, topIndices), 'all');
bottomMean = mean(bootImp(:, bottomIndices), 'all');

% T-test
[h, pValue] = ttest2(mean(bootImp(:, topIndices), 2), ...
                     mean(bootImp(:, bottomIndices), 2));

fprintf('\n=== TOP 5 vs BOTTOM 5 COMPARISON ===\n');
fprintf('Top 5 average: %.2f%%\n', topMean);
fprintf('Bottom 5 average: %.2f%%\n', bottomMean);
fprintf('Difference: %.2f%% (p = %.4e)\n', topMean - bottomMean, pValue);