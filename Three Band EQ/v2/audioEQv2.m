% a revision of audioEQ v1

function modifiedWave = audioEQv2(wave, sampleFreq, bassGain, midsGain, trebleGain)
    bassGain = db2mag(bassGain);
    midsGain = db2mag(midsGain);
    trebleGain = db2mag(trebleGain);

    % this time, use butter() instead of lowpass (see v1 reflection)
    [bassCo1, bassCo2] = butter(2, 250/(sampleFreq/2), 'low');
    [notTrebleCo1, notTrebleCo2] = butter(2, 4000/(sampleFreq/2), 'low');

    % butter() doesn't automatically apply the filter, so use filtfilt()
    bassWave = filtfilt(bassCo1, bassCo2, wave);
    notTrebleWave = filtfilt(notTrebleCo1, notTrebleCo2, wave);
    midsWave = notTrebleWave - bassWave;
    trebleWave = wave - notTrebleWave;

    bassWave = bassWave * bassGain;
    midsWave = midsWave * midsGain;
    trebleWave = trebleWave * trebleGain;

    modifiedWave = bassWave + midsWave + trebleWave;
end