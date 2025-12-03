clc;
clear;
close all;

%7 FIR

fft_ord = 1024;
fs = 10000;
t = 0:1/fs:0.1;
x = sin(2*pi*1000*t) + sin(2*pi*2000*t) + sin(2*pi*3000*t);
x_fft = abs(fft(x,fft_ord));
fr = (1:fft_ord/2)*fs/fft_ord;

N = 121;

for n = -((N-1)/2):((N-1)/2)
   % wr(n+((N-1)/2)+1) = 1; %Rectangular
    wh(n+((N-1)/2)+1) = 0.54 + 0.46*cos((2*pi*n)/(N-1)); %Hamming
   % whn(n+((N-1)/2)+1) = 0.5 + 0.5*cos((2*pi*n)/(N-1)); %Hanning
end

fc = 1500;
fc1 = 1800;
fc2 = 2200;
wc = 2*pi*fc/fs;
wc1 = 2*pi*fc1/fs;
wc2 = 2*pi*fc/fs;

for n = -(N-1)/2:(N-1)/2
    if n==0
       hd(n+((N-1)/2)+1) =  wc/pi; %LPF
       %hd(n+((N-1)/2)+1) =  1 - (wc/pi); %HPF
       %hd(n+((N-1)/2)+1) =  (wc2 - wc1)/pi; %BPF
       %hd(n+((N-1)/2)+1) =  1 - (wc2 - wc1)/pi; %BSF
    else
        hd(n+((N-1)/2)+1) =  sin(wc*n)/(pi*n); %LPF
        %hd(n+((N-1)/2)+1) =  (sin(pi*n) - sin(wc*n))/(pi*n); %HPF
        %hd(n+((N-1)/2)+1) =  (sin(wc2*n) - sin(wc1*n))/(pi*n); %BPF
        %hd(n+((N-1)/2)+1) =  (sin(pi*n) - sin(wc2*n) + sin(wc1*n))/(pi*n); %BSF     
    end
end
h = hd.*wh;
%h = hd.*wr;
%h = hd.*whm;
hr = freqz(h,1,fft_ord/2);
y = filter(h,1,x);
y_fft = abs(fft(y,fft_ord));
n_range = -(N-1)/2:(N-1)/2;

subplot(4, 2, 1);plot(t, x, 'k');title('Input Signal');ylabel('Amplitude');xlabel('Time (s)'); 
subplot(4, 2, 2);plot(fr, abs(x_fft(1:fft_ord/2)), 'k');title('Input Signal Frequency Response');ylabel('Magnitude');xlabel('Frequency (Hz)'); 
subplot(4,2,3);plot(wh,'k');xlabel("Time(s)");ylabel("Amplitude"); 
subplot(4,2,4);plot(abs(freqz(wh,1,fft_ord/2)),'k');xlabel("Frequency");ylabel("Magnitude");title("Frequency response"); 
subplot(4, 2, 5);stem(n_range, h, 'k');title('Impulse Response');ylabel('Amplitude');xlabel('n'); 
subplot(4, 2, 6);plot(fr(1:fft_ord/2), 20*log10(abs(hr)), 'k');title('Frequency Response');ylabel('Magnitude (dB)');xlabel('Frequency (Hz)'); 
subplot(4, 2, 7);plot(t, y, 'k');title('Filtered Signal');ylabel('Amplitude');xlabel('Time (s)'); 
subplot(4, 2, 8);plot(fr(1:fft_ord/2), abs(y_fft(1:fft_ord/2)), 'k');title('Filtered Signal Frequency Response');ylabel('Magnitude');xlabel('Frequency (Hz)')