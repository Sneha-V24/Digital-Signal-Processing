clc;
clear;
close all;

%2a
x = [1 2 3 4];
h = [1 0 -1 2];

%Linear convolution
m = length(x);
n = length(h);
len = m+n-1;
y1 = zeros(1,len);
for i = 1:m
    for j = 1:n
        y1(i+j-1) = y1(i+j-1) + x(i) * h(j);
    end
end

c1 = conv(x,h);

figure;

subplot(221)
stem(x,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(222)
stem(h,'k');
title('h');
xlabel('Samples');
ylabel('Amplitude');

subplot(223)
stem(y1,'k');
title('Output');
xlabel('Samples');
ylabel('Amplitude');

subplot(224)
stem(c1,'k');
title('Verificaton');
xlabel('Samples');
ylabel('Amplitude');

%2b Linear convolution - Sine and Sine
n = 0:20;
x = sin(2*pi*0.1*n);
h = sin(2*pi*0.2*n);
m = length(x);
n = length(h);
len = m+n-1;
y4 = zeros(1,len);
for i = 1:m
    for j = 1:n
        y4(i+j-1) = y4(i+j-1) + x(i) * h(j);
    end
end

c4 = conv(x,h);

figure;

subplot(221)
stem(x,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(222)
stem(h,'k');
title('h');
xlabel('Samples');
ylabel('Amplitude');

subplot(223)
stem(y4,'k');
title('Output');
xlabel('Samples');
ylabel('Amplitude');

subplot(224)
stem(c4,'k');
title('Verificaton');
xlabel('Samples');
ylabel('Amplitude');

%2c Linear convolution - Sine and Random
n = 0:20;
x = sin(2*pi*0.1*n);
h = randn(length(n));
m = length(x);
n = length(h);
len = m+n-1;
y5 = zeros(1,len);
for i = 1:m
    for j = 1:n
        y5(i+j-1) = y5(i+j-1) + x(i) * h(j);
    end
end

figure;

subplot(221)
stem(x,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(222)
stem(h,'k');
title('h');
xlabel('Samples');
ylabel('Amplitude');

subplot(223)
stem(y5,'k');
title('Output');
xlabel('Samples');
ylabel('Amplitude');

