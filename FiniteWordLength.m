clc;
clear;
close all;

%7 Finite word length effect
fft_ord = 1024;
fs = 10000;
t = 0:1/fs:0.1;
x = sin(2*pi*1000*t) + sin(2*pi*2000*t) + sin(2*pi*3000*t);
x_fft = abs(fft(x,fft_ord));
fr = (1:fft_ord/2)*fs/fft_ord;
N = 51;
fc = 1300;

for n = -((N-1)/2):((N-1)/2)
    wh(n+((N-1)/2)+1) = 0.54 + 0.46*cos((2*pi*n)/(N-1));
end
wc = 2*pi*fc/fs;
for n = -(N-1)/2:(N-1)/2
    if n==0
       hd(n+((N-1)/2)+1) =  wc/pi;
    else
        hd(n+((N-1)/2)+1) =  sin(wc*n)/(n*pi);
    end
end
h = hd.*wh;
hr = freqz(h,1,fft_ord/2);
y = filter(h,1,x);
y_fft = abs(fft(y,fft_ord));

q = quantizer('fixed','floor','saturate',[10 4]);
hr_q  = quantize(q,hr);
q1 = hr - hr_q;

qr = freqz(hr_q,1,fft_ord/2);
y1 = filter(hr_q,1,x);
y1_fft = abs(fft(y1,fft_ord));

figure;

subplot(3,2,[1 2]);
plot(fr,x_fft(1:fft_ord/2),'k');
title('Input');
xlabel('Frequency');
ylabel('Magnitude');

subplot(3,2,3);
plot(fr,20*log10(abs(hr)),'k');
title('Hamming before');
xlabel('Frequency');
ylabel('Magnitude');

subplot(3,2,4);
plot(fr,20*log10(abs(hr_q)),'k');
title('Hamming after');
xlabel('Frequency');
ylabel('Magnitude');

subplot(3,2,5);
plot(fr,y_fft(1:fft_ord/2),'k');
title('Output before');
xlabel('Frequency');
ylabel('Magnitude');

subplot(3,2,6);
plot(fr,y1_fft(1:fft_ord/2),'k');
title('Output after');
xlabel('Frequency');
ylabel('Magnitude');

