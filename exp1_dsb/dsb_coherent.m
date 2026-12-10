function dsb_coherent(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio)
% =========================================================================
% Experiment 1 (Part 2): DSB-SC Coherent Detection (Noise, Freq & Phase Error)
% Covers Procedure Steps 8 - 10
% =========================================================================
% RULE: Do NOT use built-in ammod or amdemod.
%
% WHAT TO WRITE HERE:
% 1. Generate DSB-SC signal:
%       s_sc = m_up .* cos(2 * pi * Fc * t_up);
%
% 2. STEP 8 - Coherent detection with AWGN (SNR = 0, 10, 30 dB):
%    For each snr_val in SNRs:
%    - Add noise: r_noisy = awgn(s_sc, snr_val, 'measured');
%    - Multiply by synchronized local carrier: v = 2 * r_noisy .* cos(2 * pi * Fc * t_up);
%    - Low-pass filter at BW (4 kHz) using ideal_filter(v, Fs_high, 'low', BW).
%    - Downsample to Fs_orig (resample(..., 12, 125)).
%    - Plot and save BOTH time waveform and spectrum into plots/exp1/.
%    - If play_audio is true, normalize and play with sound().
%
% 3. STEP 9 - Frequency error (F_rx = 100.1 kHz instead of 100 kHz):
%    - Multiply s_sc (no noise) by 2 * cos(2 * pi * 100.1e3 * t_up).
%    - Apply 4 kHz ideal LPF and downsample to Fs_orig.
%    - Plot and save time waveform and spectrum; play back if play_audio is true.
%    - Note the error and name of the phenomenon (beat effect / beating) in report/exp1_notes.md.
%
% 4. STEP 10 - Phase error (20 degrees):
%    - Multiply s_sc by 2 * cos(2 * pi * Fc * t_up + deg2rad(20)).
%    - Apply 4 kHz ideal LPF and downsample to Fs_orig.
%    - Plot and save time waveform and spectrum; note the cos(20 deg) attenuation
%      in report/exp1_notes.md.
% =========================================================================

% TODO: implement Experiment 1 Steps 8 - 10

end
