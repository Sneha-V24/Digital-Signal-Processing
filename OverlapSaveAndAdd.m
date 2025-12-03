clc;
clear;
close all;

x = [3,-1,0,1,3,2,0,1,2,1];
h = [1,1,1];
N = length(x);
M = length(h);
h = [h zeros(1,(M-1))];
L = length(h);

%4a Overlap Save
K1 = ceil(N/M) + 1;
N1 = L + M*(K1-1);
x1 = [zeros(1,(M-1)) x zeros(1,(N1-(M-1)-N))];
x2 = [];
y1 = [];
y2 = [];
for i = 1:K1
    x2 = x1(M*(i-1)+1:M*(i-1)+L);
    y1 = cconv(x2,h,N1);
    y2 = [y2 y1(M:L)];
end

%4b Overlap Add
K2 = ceil(N/M);
x2 = [x zeros(1,M*K2-N)];
x3 = [];
y3 = [];
y4 = [];
y5 = [];
for i = 1:K2
    x3 = [x2(M*(i-1)+1:M*i) zeros(1,M-1)];
    y3 = cconv(x3,h);
    y4(i,:) = [zeros(1,(M*(i-1))) y3 zeros(1,M*(K2-i))];
end
y5 = sum(y4(:,:));

figure;
subplot(411);
stem(x,'k');
title('x');
xlabel('Samples');
ylabel('Amplitude');

subplot(412);
stem(h,'k');
title('h');
xlabel('Samples');
ylabel('Amplitude');

subplot(413);
stem(y2,'k');
title('Overlap save');
xlabel('Samples');
ylabel('Amplitude');
axis tight;
xlim([0,12]);

subplot(414);
stem(y5,'k');
title('Overlap add');
xlabel('Samples');
ylabel('Amplitude');
axis tight;
xlim([0,12]);

