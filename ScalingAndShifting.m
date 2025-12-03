figure;

x = -5:0.1:5;

subplot(321);
stem(x,rectpuls(x),'k');
title('Rectangular');
xlabel('Samples');
ylabel('Amplitude');

subplot(322);
stem(x,rectpuls(2*x),'k');
title('Compressed');
xlabel('Samples');
ylabel('Amplitude');

subplot(323);
stem(x,rectpuls(0.5*x),'k');
title('Expanded');
xlabel('Samples');
ylabel('Amplitude');

subplot(324);
stem(x,rectpuls(x+0.5),'k');
title('Left shift');
xlabel('Samples');
ylabel('Amplitude');

subplot(325);
stem(x,rectpuls(x-0.5),'k');
title('Right shift');
xlabel('Samples');
ylabel('Amplitude');