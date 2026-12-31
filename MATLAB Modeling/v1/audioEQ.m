% a functional implementation of my 3 band digital audio equalizer

function modifiedWave = audioEQ(wave, sampleFreq, bassGain, ...
    midsGain, trebleGain)
    bassGain = 10^(bassGain/20);
    midsGain = 10^(midsGain/20);
    trebleGain = 10^(trebleGain/20);

    bassWave = lowpass(wave, 250, sampleFreq, "Steepness", 0.99);
    everythingExceptTreble = lowpass(wave, 4000, sampleFreq, "Steepness", 0.99);
    trebleWave = wave - everythingExceptTreble;
    midsWave = everythingExceptTreble - bassWave;

    adjBass = bassWave * bassGain;
    adjMids = midsWave * midsGain;
    adjTreble = trebleWave * trebleGain;

    modifiedWave = adjTreble + adjMids + adjBass;
end