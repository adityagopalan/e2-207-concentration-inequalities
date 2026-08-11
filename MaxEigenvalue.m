function [ RandomSample, Min, Max ] = MaxEigenvalue(Parameter)
% Largest eigenvalue of a symmetric square matrix of size n=Parameter with standard
% normal entries on the lower triangular part, divided by sqrt(n)

n = Parameter; % size of random symmetric matrix

M = normrnd(0,1,n,n);
M = (M + M')/2;

RandomSample = eigs(M,1,'la')/sqrt(n);
Min = 0;
Max = 2;

end

