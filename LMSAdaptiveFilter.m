clc;
clear;
close all;

%9 LMS Adaptive filtering
figure;
fs = 10000;
f = 1000;
t = 0:1/fs:0.01;

d = 2*sin(2*pi*f*t);
subplot(411);
plot(d,'k');
title('Desired');
xlabel('Frequency');
ylabel('Amplitude');

N = numel(d);
x = d + 0.5*randn(1,N);
subplot(412);
plot(x,'k');
title('Corrupted');
xlabel('Frequency');
ylabel('Amplitude');

mu = 0.002;
M = 256;
nk = 0:N-1;
u = zeros(M,1);
w = zeros(M,1);

for n = 1:N
    u = [x(n); u(1:end-1)];
    y(n) = w'*u;
    e(n) = d(n) - y(n);
    w = w + mu*e(n)*u;
end

subplot(413);
plot(nk,d,nk,y);
title('Estimation');
xlabel('Frequency');
ylabel('Amplitude');

subplot(414);
plot(nk, e.^2);
title('Error');
xlabel('Frequency');
ylabel('Amplitude');


