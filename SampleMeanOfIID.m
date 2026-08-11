function [ RandomSample, Min, Max ] = SampleMeanOfIID(Parameter)
% Mean of n=Parameter independently sampled Bernoulli(1/2) random variables

RandomSample = mean(binornd(1,0.5,1,Parameter));
Min = 0;
Max = 1; 

end

