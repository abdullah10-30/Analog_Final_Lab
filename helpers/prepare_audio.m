function [m_filt, Fs_orig, m_up, t_up] = prepare_audio(audio_path, BW, Fs_high, play_audio)
% =========================================================================
% Shared Audio Preprocessing (Steps 1 - 4 of all experiments)
% =========================================================================
% WHAT TO WRITE HERE:
% 1. Read the audio file with [m, Fs_orig] = audioread(audio_path).
%    - Force it to mono and a column vector: m = m(:, 1); m = m(:);
%    - (Tip for fast testing in MATLAB Online: you can temporarily slice
%      the first 3 seconds while debugging, then remove the slice for final plots.)
% 2. Plot the spectrum of the original audio signal using plot_fft(...)
%    and save it to plots/exp1/ using save_fig(...).
% 3. Filter out all frequencies > BW (4 kHz) using ideal_filter(m, Fs_orig, 'low', BW).
%    - Make sure the result is real (no tiny imaginary residuals from ifft).
% 4. Plot the filtered signal in BOTH time domain and frequency domain, and save.
% 5. If play_audio is true, play the filtered audio with sound(m_filt, Fs_orig)
%    to verify there is minimal distortion.
% 6. Upsample m_filt from Fs_orig (48 kHz) to Fs_high (500 kHz) using resample:
%       ratio: 500000 / 48000 = 125 / 12  ->  m_up = resample(m_filt, 125, 12);
%    - Ensure m_up is a column vector: m_up = m_up(:);
% 7. Build the matching time vector (also a column vector):
%       t_up = (0:length(m_up)-1)' / Fs_high;
% =========================================================================

% TODO: implement Steps 1 - 4 and upsampling

end
