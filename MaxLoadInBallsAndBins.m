function [ RandomSample, Min, Max ] = MaxLoadInBallsAndBins(Parameter)
%UNTITLED4 Summary of this function goes here
%   Detailed explanation goes here

n = Parameter;

% throw n balls into n bins
r = mnrnd(n,ones(1,n)/n);

RandomSample = max(r)/log(n);
Min = 0;
Max = 3;

end

