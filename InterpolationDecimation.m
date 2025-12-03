clc;
clear;
close all;
x = [1 2 3 4 5 6];
q = length(x);
I = 2;
D = 2;

%8a Interpolation of sequence
k = 0;
x_int = zeros(1,q*I);
for i = 1:q
    x_int(i+k) = x(i);
    k = k+I-1;
end

%8b Decimation of sequence
k = 1;
x_dec = zeros(1,ceil(q/D));
for i = 1:D:q
    x_dec(k) = x(i);
    k = k+1;
end

figure;

subplot(311);
stem(x,'k');
title('Input');
xlabel('Samples');
ylabel('Amplitude');

subplot(312);
stem(x_int,'k');
title('I');
xlabel('Samples');
ylabel('Amplitude');

subplot(313);
stem(x_dec,'k');
title('D');
xlabel('Samples');
ylabel('Amplitude');

%8c Interpolation and decimation of sine signal
fs = 10000;
t = 0:1/fs:2/1000;
x = sin(2*pi*1000*t);
k = 0;
x_int = zeros(1,q*I);
for i = 1:q
    x_int(i+k) = x(i);
    k = k+I-1;
end
t1 = 0:1/(I*fs):2/1000;
y = interp1(t,x,t1);
k = 1;
x_dec = zeros(1,ceil(q/D));
for i = 1:D:q
    x_dec(k) = x(i);
    k = k+1;
end

figure;

subplot(411);
stem(x,'k');
title('Input');
xlabel('Samples');
ylabel('Amplitude');

subplot(412);
stem(x_int,'k');
title('I');
xlabel('Samples');
ylabel('Amplitude');

subplot(413);
stem(x_int,'k');
hold on;
stem(y,'bd:');
title('Reconstructed');
xlabel('Samples');
ylabel('Amplitude');

subplot(414);
stem(x_dec,'k');
title('D');
xlabel('Samples');
ylabel('Amplitude');

