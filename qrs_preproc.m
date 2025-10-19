function y = qrs_preproc(x, fs)
% Bandpass FIR 5–25 Hz (~64 taps), acausal (filtfilt)
nTaps = 64;
f1 = 5/(fs/2); f2 = 25/(fs/2);
b = fir1(nTaps-1, [f1 f2], 'bandpass', kaiser(nTaps, 5));
y = filtfilt(b, 1, x);
end
