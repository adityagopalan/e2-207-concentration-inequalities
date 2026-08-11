function [ output_args ] = plotSampleDistribution(Sampler, Parameter)
%PLOTSAMPLEDISTRIBUTION: draw random samples and plot their distribution
%randomVariable: Handle to a function that gives one random sample of a
%random variable

tic
NumTrials = 1000;
NumBins = 21;
X = zeros(1,NumTrials);
for i=1:NumTrials
    [X(i), L, U] = Sampler(Parameter);
end


bins = linspace(L, U, NumBins);
output_args = histogram(X, 'Normalization', 'probability', 'BinLimits', [L,U], 'BinWidth', (U-L)/NumBins);
ylim([0 1]);
title(strcat('n = ', int2str(Parameter)), 'FontSize', 20);
xlabel('Value');
ylabel('Relative Frequency');
toc

end

