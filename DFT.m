clc;
clear;
close all;

%3a DFT for sequence
x = [1 0 -1 0];
N = length(x);
X = zeros(1,N);
for k = 0:N-1
    for n = 0:N-1
        X(k+1) = X(k+1) + x(n+1) * exp(-1i*2*pi*k*n/N);
    end
end

figure;

subplot(311);
stem(x,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(312);
stem(abs(X),'k');
title('Magnitude spectrum');
xlabel('Frequency index');
ylabel('Magnitude');

subplot(313);
plot(angle(X),'k');
title('Phase spectrum');
xlabel('Frequency index');
ylabel('Amplitude');

%3b DFT for sine wave
fs = 10000;
t = 0:1/fs:1/1000;
x1 = sin(2*pi*1000*t);
N = length(x);
X1 = zeros(1,N);
for k = 0:N-1
    for n = 0:N-1
        X1(k+1) = X1(k+1) + x1(n+1) * exp(-1i*2*pi*k*n/N);
    end
end

for i =0:N-1
    f(i+1) = (fs/N)*i;
end

figure;

subplot(311);
stem(x1,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(312);
stem(f,abs(X1),'k');
title('Magnitude spectrum');
xlabel('Frequency index');
ylabel('Magnitude');

subplot(313);
plot(f,angle(X1),'k');
title('Phase spectrum');
xlabel('Frequency index');
ylabel('Amplitude');

%3c DFT for sine wave with high value of N with zero padding
fs = 10000;
t = 0:1/fs:1/1000;
x1 = sin(2*pi*1000*t);
N = 5000;
xp = [x1 zeros(1,N-length(x1))]
X1 = zeros(1,N);
for k = 0:N-1
    for n = 0:N-1
        X1(k+1) = X1(k+1) + xp(n+1) * exp(-1i*2*pi*k*n/N);
    end
end

for i =0:N-1
    f(i+1) = (fs/N)*i;
end

figure;

subplot(211);
plot(xp,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(212);
plot(f,abs(X1),'k');
title('Magnitude spectrum');
xlabel('Frequency index');
ylabel('Magnitude');

%3d DFT for sine wave with high value of N with large number of cycles
fs = 10000;
t = 0:1/fs:10/1000;
x1 = sin(2*pi*1000*t);
N = 5000;
xp = [x1 zeros(1,N-length(x1))]
X1 = zeros(1,N);
for k = 0:N-1
    for n = 0:N-1
        X1(k+1) = X1(k+1) + xp(n+1) * exp(-1i*2*pi*k*n/N);
    end
end

for i =0:N-1
    f(i+1) = (fs/N)*i;
end

figure;

subplot(211);
stem(xp,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(212);
stem(f,abs(X1),'k');
title('Magnitude spectrum');
xlabel('Frequency index');
ylabel('Magnitude');

%3e DFT for multiple sine waves
fs = 10000;
t = 0:1/fs:1/1000;
x1 = sin(2*pi*500*t) + sin(2*pi*1500*t) + sin(2*pi*2500*t);
N = length(x);
X2 = zeros(1,N);
for k = 0:N-1
    for n = 0:N-1
        X2(k+1) = X2(k+1) + x1(n+1) * exp(-1i*2*pi*k*n/N);
    end
end

for i =0:N-1
    f = (0:N-1) * fs / N;
end

figure;

subplot(311);
stem(x1,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(312);
stem(f,abs(X2),'k');
title('Magnitude spectrum');
xlabel('Frequency index');
ylabel('Magnitude');

%3f DFT using DIT
x = [1 0 -1 0];
l = length(x);
N = 2^nextpow2(l);
xp = [x zeros(1,N-1)]
xo = xp(1:2:end);
xe = xp(2:2:end);
X = zeros(1,N);
for k = 0:N-1
    for n = 0:N/2-1
        X(k+1) = X(k+1) + xe(n+1)*exp(-1i*4*pi*k*n/N) + exp(-1i*2*pi*k/N)*xo(n+1)*exp(-1i*4*pi*k*n/N);
    end
end

subplot(211);
stem(x,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(212);
stem(abs(X),'k');
title('Magnitude spectrum');
xlabel('Frequency index');
ylabel('Magnitude');

%3g DFT using DIF
x = [1 0 -1 0];
l = length(x);
N = 2^nextpow2(l);
xp = [x zeros(1,N-1)]
x1 = xp(1:N/2);
x2 = xp(((N/2)+1):N);
X = zeros(1,N);
for k = 0:N-1
    for n = 0:N/2-1
        X(k+1) = X(k+1) + x1(n+1)*exp(-1i*2*pi*k*n/N) + exp(-1i*pi*k)*x2(n+1)*exp(-1i*2*pi*k*n/N);
    end
end
figure;
subplot(211);
stem(x,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(212);
stem(abs(X),'k');
title('Magnitude spectrum');
xlabel('Frequency index');
ylabel('Magnitude');
 
