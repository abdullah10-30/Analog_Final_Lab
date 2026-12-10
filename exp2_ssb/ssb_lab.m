function ssb_lab(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio)
    out_dir = fullfile('plots', 'exp2');
    if ~exist(out_dir, 'dir'), mkdir(out_dir); end

    m_up = m_up(:);
    t_up = t_up(:);        
    carrier = cos(2*pi*Fc*t_up);
    s_dsb = m_up .* carrier;
    plot_spectrum(s_dsb, Fs_high, [-110e3 110e3], 'DSB-SC spectrum', ...
                  fullfile(out_dir, '01_dsb_sc_spectrum.png'));

    s_ssb = ideal_filter(s_dsb, Fs_high, 'bandpass', [Fc - BW, Fc]);
    s_ssb = s_ssb(:);
    plot_spectrum(s_ssb, Fs_high, [-110e3 110e3], 'SSB-SC (LSB), ideal filter', ...
                  fullfile(out_dir, '02_ssb_ideal_spectrum.png'));

    v = s_ssb .* (4*carrier);
    rx = ideal_filter(v, Fs_high, 'bandpass', [0, BW]);
    rx = to_audio_rate(rx, Fs_high, Fs_orig);
    plot_time_freq(rx, Fs_orig, 'Coherent detection, ideal SSB-SC', ...
                   fullfile(out_dir, '03_rx_ideal.png'));
    play_signal(rx, Fs_orig, play_audio);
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
