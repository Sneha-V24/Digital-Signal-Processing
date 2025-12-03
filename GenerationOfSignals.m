clc;
clear;
close all;

figure;

x = linspace(-10,10,25);

subplot(431);
grid on;
stem(x,x==0,'k');
title('Unit impulse');
xlabel('Samples');
ylabel('Amplitude');

subplot(432);
grid on;
stem(x,x>=0,'k');
title('Unit step');
xlabel('Samples');
ylabel('Amplitude');

subplot(433);
grid on;
stem(x,x.*(x>=0),'k');
title('Unit ramp');
xlabel('Samples');
ylabel('Amplitude');

x = linspace(-2*pi,2*pi,25);

subplot(434);
grid on;
stem(x,exp(x),'k');
title('Exponential');
xlabel('Samples');
ylabel('Amplitude');

x = linspace(-5,5,26);

subplot(435);
grid on;
stem(x,rectpuls(x),'k');
title('Rectangular');
xlabel('Samples');
ylabel('Amplitude');

subplot(436);
grid on;
stem(x,square(x),'k');
title('Square');
xlabel('Samples');
ylabel('Amplitude');

f = 10000
fs = 100000
t = 0:1/fs:1/f;

subplot(437);
grid on;
stem(t,sin(2*pi*f*t),'k');
title('Sine');
xlabel('Samples');
ylabel('Amplitude');

subplot(438);
grid on;
stem(t,sawtooth(2*pi*f*t,0.5),'k');
title('Triangular');
xlabel('Samples');
ylabel('Amplitude');

subplot(4,3,9);
grid on;
stem(randn(10),'k');
title('Random');
xlabel('Samples');
ylabel('Amplitude');

subplot(4,3,10);
grid on;
stem((sin(pi*x))./(pi*x),'k');
title('Sinc');
xlabel('Samples');
ylabel('Amplitude');
















