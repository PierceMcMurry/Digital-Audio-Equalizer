%[text] Digital Audio Equalizer
%[text] This MATLAB file will model the behavior of a three-band digital audio equalizer. First, import an audio file of choice. I used the copyright-free song "Scarlet Fire" by Otis McDonald due to its wide range of sound frequencies.
[samples, sampFreq] = audioread("ScarletFire.wav");
%[text] This equalizer will adjust gain across three different audible spectrums - bass (\<250 Hz), mids (250Hz to 4kHz) and treble (\>4kHz). Define three variables to represent that gain in decibels, where a zero value represents no change.
%%
bassGainDB = 0;
midsGainDB = 0;
trebleGainDB = 0;
%[text] Convert those gain values into linear multipliers.
%%
bassGain = 10^(bassGainDB/20) %[output:9294c561]
midsGain = 10^(midsGainDB/20) %[output:054c9b81]
trebleGain = 10^(trebleGainDB/20) %[output:76685082]
%[text] Split the signal into its constituent frequencies using low pass filters. A subtraction-based method is used to reduce the number of filters necessary. As the number of filters used increases, so does the deviation of the reproduced signal relative to the original song.
%%
bass = lowpass(samples, 250, sampFreq, "Steepness", 0.99);
everythingExceptTreble = lowpass(samples, 4000, sampFreq, "Steepness", 0.99);
treble = samples - everythingExceptTreble;
mids = everythingExceptTreble - bass;
%[text] Now apply the linear multipliers created previously.
%%
bass = bass * bassGain %[output:74abcb7f]
mids = mids * midsGain %[output:4bb1bb7b]
treble = treble * trebleGain %[output:0b1ec360]
%[text] Put the frequency bands back together to reconstruct the adjusted sound. Also measure RMS deviation from the original signal.
%%
reconstructed = bass + mids + treble; %[output:53a02278]
rmsDeviation = sqrt(mean((max(abs(samples(:) - reconstructed(:)))^2)))
%[text] Implement clipping protection, scaling the waveform down until its amplitude is similar to that of the original signal.
%%
peak = max(abs(reconstructed(:)));
if peak > 1
    reconstructed = reconstructed / peak;
end
%[text] Now play the modified sound!
%%
sound(reconstructed, sampFreq)

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":19.2}
%---
%[output:9294c561]
%   data: {"dataType":"textualVariable","outputData":{"name":"bassGain","value":"1"}}
%---
%[output:054c9b81]
%   data: {"dataType":"textualVariable","outputData":{"name":"midsGain","value":"1"}}
%---
%[output:76685082]
%   data: {"dataType":"textualVariable","outputData":{"name":"trebleGain","value":"1"}}
%---
%[output:74abcb7f]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"bass","rows":7.379968E+6,"type":"double","value":[["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"]]}}
%---
%[output:4bb1bb7b]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"mids","rows":7.379968E+6,"type":"double","value":[["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"]]}}
%---
%[output:0b1ec360]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"treble","rows":7.379968E+6,"type":"double","value":[["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"],["0","0"]]}}
%---
%[output:53a02278]
%   data: {"dataType":"textualVariable","outputData":{"name":"rmsError","value":"1.1102e-16"}}
%---
