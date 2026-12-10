function dsb_envelope(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio)
% =========================================================================
% Experiment 1 (Part 1): DSB-SC & DSB-TC Modulation + Envelope Detection
% Covers Procedure Steps 5 - 7
% =========================================================================
% RULE: Do NOT use built-in ammod or amdemod.
%
% WHAT TO WRITE HERE:
% 1. Generate the carrier (column vector):
%       carrier = cos(2 * pi * Fc * t_up);
% 2. Generate DSB-SC:
%       s_sc = m_up .* carrier;
% 3. Generate DSB-TC with modulation index = 0.5:
%       A_dc = 2 * max(abs(m_up));
%       s_tc = (A_dc + m_up) .* carrier;
% 4. Plot and save the frequency spectrum of BOTH s_sc and s_tc
%    (use plot_fft and save_fig into 'exp1').
% 5. Envelope detection (no noise) for BOTH signals:
%       env_sc = abs(hilbert(s_sc));
%       env_tc = abs(hilbert(s_tc));
%    - For DSB-TC, remove the DC bias after detection: env_tc = env_tc - mean(env_tc);
% 6. Downsample BOTH detected signals back to Fs_orig (48 kHz) using
%    resample(..., 12, 125) before plotting time waveforms and playing audio.
%    (Plotting downsampled signals also keeps MATLAB Online from freezing.)
% 7. Plot and save the time-domain received signals for both DSB-SC and DSB-TC.
% 8. If play_audio is true, normalize and play both received signals with sound().
% 9. Write your observation in report/exp1_notes.md about which modulation works
%    with an envelope detector and why DSB-SC gets distorted (phase reversals).
% =========================================================================

% TODO: implement Experiment 1 Steps 5 - 7

end
