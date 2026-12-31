%visualizing the output of the second revision of audioEQ
% (more or less a copy of the test document for v1)

%visualization of the behavior of the audioEQ function
sampleFreq = 44100;

impulseSig = zeros(2 * sampleFreq, 1);
impulseSig(44100) = 1;

response = audioEQv2(impulseSig, sampleFreq, 6, -3, 3);

responseFourier = fft(response);
decibelMagnitude = mag2db(abs(responseFourier));

N = length(response);
frequencies = (0:N-1) * sampleFreq/N;
k = 2:floor(N/2)+1;

semilogx(frequencies(k), decibelMagnitude(k))

xlim([20 20000]);
ylim([-12 12])
xline(250, '--', 'Bass crossover');
xline(4000, '--', 'Treble crossover');
yline(0, '--');
xlabel('Frequency (Hz)');
ylabel('Gain (dB)');
title('Equalizer Frequency Response');
grid on;