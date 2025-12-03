
figure;
f = 5;
t = 1/f

t1 = 0:1/80:2*t;
t2 = 0:1/10:2*t;
t3 = 0:1/6:2*t;

x1 = sin(2*pi*f*t1);
x2 = sin(2*pi*f*t2);
x3 = sin(2*pi*f*t3);

subplot(311);
stem(x1,'k');
title('> Nyquist rate');
xlabel('Samples');
ylabel('Amplitude');

subplot(312);
stem(round(x2),'k');
title('= Nyquist rate');
xlabel('Samples');
ylabel('Amplitude');

subplot(313);
stem(x3,'k');
title('< Nyquist rate');
xlabel('Samples');
ylabel('Amplitude');
