function [ RandomSample, Min, Max ] = LengthOfLongestCommonSubstr(Parameter)
% Length of the longest common subsequence of two length n strings with letters
% drawn uniformly at random from alphabet size k


n = Parameter(1); % string length
k = Parameter(2); % string alphabet

% generate 2 random strings
str1 = randsample(k,n,true);
str2 = randsample(k,n,true);

[x, y, z] = LCS(str1, str2);
RandomSample = y;
Min = 0;
Max = ceil(2*(n*2/sqrt(k)));

end

