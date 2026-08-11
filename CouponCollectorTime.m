function [ RandomSample, Min, Max ] = CouponCollectorTime(Parameter)
% Time taken to collect n=Parameter different coupons, scaled by n*log(n)

n = Parameter; % number of coupons

r = geornd((n+1-[1:n])/n);
RandomSample = sum(r/(n*log(n)));
Min = 0;
Max = 2;

end

