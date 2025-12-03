clc;
clear;
close all;

%2a
x = [1 2 3 4];
h = [1 0 -1 2];

%Correlation
m = length(x);
n = length(h);
len = m+n-1;
y3 = zeros(1,len);
hf = fliplr(h);
for i = 1:len
    for j = 1:n
        if ((i-j+1) > 0 && (i-j+1) <= m)
            y3(i) = y3(i) + x(i-j+1) * hf(j);
        end
    end
end

c3 = xcorr(x,h);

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
stem(y3,'k');
title('Output');
xlabel('Samples');
ylabel('Amplitude');

subplot(224)
stem(c3,'k');
title('Verificaton');
xlabel('Samples');
ylabel('Amplitude');
