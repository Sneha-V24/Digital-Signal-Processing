clc;
clear;
close all;

%N band Equalizer
fft_ord = 1024;
fs = 44000;
t = 0:1/fs:0.01;
fm = [200 750 1800 2500 4500 6300 10500];
N = 101;

x = zeros(1,length(t))
for i = 1:length(fm)
    x = x + sin(2*pi*fm(i)*t);
end
x_fft = abs(fft(x,fft_ord))

fr = (1:fft_ord/2)*fs/fft_ord;

fc1 = [100 1000];
fc2 = [1000 3000];
fc3 = [3000 8000];
fc4 = [8000 20000];

h1 = fir1(N-1,2*fc1/fs,rectwin(N));
hr1 = freqz(h1,1,fft_ord/2);
y1 = filter(h1,1,x);
y1_fft = abs(fft(y1,fft_ord));

h2 = fir1(N-1,2*fc2/fs,rectwin(N));
hr2 = freqz(h2,1,fft_ord/2);
y2 = filter(h2,1,x);
y2_fft = abs(fft(y2,fft_ord));

h3 = fir1(N-1,2*fc3/fs,rectwin(N));
hr3 = freqz(h3,1,fft_ord/2);
y3 = filter(h3,1,x);
y3_fft = abs(fft(y3,fft_ord));

h4 = fir1(N-1,2*fc4/fs,rectwin(N));
hr4 = freqz(h4,1,fft_ord/2);
y4 = filter(h4,1,x);
y4_fft = abs(fft(y4,fft_ord));

gain1 = dfilt.scalar(1);
gain2 = dfilt.scalar(0.8);
gain3 = dfilt.scalar(0.5);
gain4 = dfilt.scalar(0.2);

F1 = dfilt.dffir(h1);
H1 = dfilt.cascade(gain1,F1);
F2 = dfilt.dffir(h2);
H2 = dfilt.cascade(gain2,F2);
F3 = dfilt.dffir(h3);
H3 = dfilt.cascade(gain3,F3);
F4 = dfilt.dffir(h4);
H4 = dfilt.cascade(gain3,F3);

Equalizer = dfilt.parallel(H1,H2,H3,H4);
[h,w] = freqz(Equalizer, fft_ord, fs);

y_eq = filter(real(h),1,x);
y_eq1 = abs(fft(y_eq,fft_ord));

y_eq2 = h'.*x_fft;
y_eq3 = abs(ifft(y_eq2,fft_ord));

subplot(341);
plot(fr,x_fft(1:fft_ord/2),'k');
title('Estimation');
xlabel('Frequency');
ylabel('Magnitude');

subplot(342);
plot(fr,20*log10(abs(hr1)),'k');
title('F1');
xlabel('Frequency');
ylabel('Magnitude');

subplot(343);
plot(fr,y1_fft(1:fft_ord/2),'k');
title('F1');
xlabel('Frequency');
ylabel('Magnitude');

subplot(344);
plot(fr,20*log10(abs(hr2)),'k');
title('F2');
xlabel('Frequency');
ylabel('Magnitude');

subplot(345);
plot(fr,y2_fft(1:fft_ord/2),'k');
title('F2');
xlabel('Frequency');
ylabel('Magnitude');

subplot(346);
plot(fr,20*log10(abs(hr3)),'k');
title('F3');
xlabel('Frequency');
ylabel('Magnitude');

subplot(347);
plot(fr,y3_fft(1:fft_ord/2),'k');
title('F3');
xlabel('Frequency');
ylabel('Magnitude');

subplot(348);
plot(fr,20*log10(abs(hr4)),'k');
title('F4');
xlabel('Frequency');
ylabel('Magnitude');

subplot(349);
plot(fr,y4_fft(1:fft_ord/2),'k');
title('F4');
xlabel('Frequency');
ylabel('Magnitude');

subplot(3,4,10);
plot(w,20*log10(abs(h)),'k');
title('EMR');
xlabel('Frequency');
ylabel('Magnitude');

subplot(3,4,11);
plot(fr,y_eq1(1:fft_ord/2),'k');
title('EO');
xlabel('Frequency');
ylabel('Magnitude');

subplot(3,4,12);
plot(fr,y_eq3(1:fft_ord/2),'k');
title('EO');
xlabel('Frequency');
ylabel('Magnitude');