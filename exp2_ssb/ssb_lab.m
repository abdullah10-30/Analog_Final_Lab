function ssb_lab(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio)
% =========================================================================
% Experiment 2: Single Sideband Modulation (SSB-SC & SSB-TC)
% Covers Procedure Steps 5 - 9 (Steps 1 - 4 come from prepare_audio)
% =========================================================================
% RULE: Do NOT use built-in ammod or amdemod.
%
% WHAT TO WRITE HERE:
% 1. Generate DSB-SC signal at Fc = 100 kHz and plot/save its spectrum:
%       s_dsb = m_up .* cos(2 * pi * Fc * t_up);
%
% 2. STEP 5 - Ideal SSB-SC (LSB only):
%    - Remove the USB (100 - 104 kHz) and keep the LSB (96 - 100 kHz)
%      using ideal_filter(s_dsb, Fs_high, 'bandpass', [Fc - BW, Fc]).
%    - Plot and save the LSB spectrum in plots/exp2/.
%
% 3. STEP 6 - Coherent detection of ideal SSB-SC (no noise):
%    - Multiply by 4 * cos(2 * pi * Fc * t_up) (factor of 4 restores SSB amplitude).
%    - Apply 4 kHz ideal LPF, downsample to Fs_orig (12/125), plot time & spectrum,
%      and play back if play_audio is true.
%
% 4. STEP 7 - Repeat Steps 5 & 6 using a practical 4th-order Butterworth filter:
%    - Design a 4th-order Butterworth LPF at Fc (100 kHz) to cut off USB:
%         [b, a] = butter(4, Fc / (Fs_high / 2), 'low');
%         s_ssb_butter = filter(b, a, s_dsb);
%    - Plot its spectrum, coherently demodulate (use a 4th-order Butterworth LPF
%      at BW = 4 kHz at the receiver as well), downsample, plot waveform/spectrum,
%      and compare with the ideal filter in report/exp2_notes.md.
%
% 5. STEP 8 - Ideal SSB-SC with AWGN (SNR = 0, 10, 30 dB):
%    - For each snr_val in SNRs: add noise with awgn(..., snr_val, 'measured'),
%      coherently demodulate, downsample, plot time & spectrum, play if enabled.
%
% 6. STEP 9 - Ideal SSB-TC + Envelope Detector (no noise):
%    - Add DC bias = 2 * max(abs(m_up)) to m_up, modulate to DSB-TC, then
%      ideally filter out the USB (keep carrier + LSB, e.g. ideal LPF at Fc
%      or BPF [Fc - BW, Fc] carefully keeping the carrier at Fc).
%    - Plot SSB-TC waveform (strided/zoomed so browser doesn't freeze) and spectrum.
%    - Demodulate with abs(hilbert(...)), remove DC offset, downsample to Fs_orig,
%      plot waveform, and play back if play_audio is true.
% =========================================================================

% TODO: implement Experiment 2 Steps 5 - 9

end
