clc;
clear;
close all;
x = [1 2 3 4];
h = [1 0 -1 2];
%Circular convolution
m = length(x);
n = length(h);
nc = max(m,n)
x1 = [x, zeros(1,nc-m)];
h1 = [h, zeros(1,nc-n)];
y2 = zeros(1,nc);
for i = 1:nc
    for j = 1:nc
        idx = mod(i-j,nc)+1;
        y2(i) = y2(i) + x1(j) * h1(idx);
    end
end

c2 = cconv(x,h,nc);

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
stem(y2,'k');
title('Output');
xlabel('Samples');
ylabel('Amplitude');

subplot(224)
stem(c2,'k');
title('Verificaton');
xlabel('Samples');
ylabel('Amplitude');