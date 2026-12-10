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
% STEP 7: Practical Butterworth filters
    % butter(4,...) bandpass: 4th order prototype (8th order overall)
    [b, a] = butter(4, [Fc-BW, Fc]/(Fs_high/2), 'bandpass');
    s_ssb_butter = filter(b, a, s_dsb);
    plot_spectrum(s_ssb_butter, Fs_high, [-110e3 110e3], 'SSB-SC Butterworth', ...
        fullfile(out_dir, '04_ssb_butterworth.png'));

    v_butter = s_ssb_butter .* (4*carrier);
    [b, a] = butter(4, BW/(Fs_high/2), 'low');
    rx_butter = filter(b, a, v_butter);
    rx_butter = to_audio_rate(rx_butter, Fs_high, Fs_orig);
    plot_time_freq(rx_butter, Fs_orig, 'Butterworth detection', ...
        fullfile(out_dir, '05_rx_butterworth.png'));
    play_signal(rx_butter, Fs_orig, play_audio);

    % STEP 8: SSB-SC with AWGN
    for snr_val = SNRs
        s_noisy = awgn(s_ssb, snr_val, 'measured');
        v_noisy = s_noisy .* (4*carrier);
        rx_noisy = ideal_filter(v_noisy, Fs_high, 'low', BW);
        rx_noisy = to_audio_rate(rx_noisy, Fs_high, Fs_orig);

        filename = sprintf('06_rx_noise_%ddB.png', snr_val);
        plot_time_freq(rx_noisy, Fs_orig, sprintf('SSB-SC SNR = %d dB', snr_val), ...
            fullfile(out_dir, filename));
        play_signal(rx_noisy, Fs_orig, play_audio);
    end

    % STEP 9: SSB-TC with envelope detector
    DC_bias = 2 * max(abs(m_up));
    s_ssb_tc = s_ssb + DC_bias * carrier;
    plot_spectrum(s_ssb_tc, Fs_high, [-110e3 110e3], 'SSB-TC spectrum', ...
        fullfile(out_dir, '07_ssb_tc_spectrum.png'));

    % Plot 2 ms around the loudest part of the message
    [~, k] = max(abs(m_up));
    idx = max(1, k-500) : min(length(s_ssb_tc), k+500);
    fig = figure('Visible', 'off');
    plot(t_up(idx), s_ssb_tc(idx));
    title('SSB-TC transmitted waveform');
    xlabel('Time (s)');
    ylabel('Amplitude');
    grid on;
    saveas(fig, fullfile(out_dir, '08_ssb_tc_waveform.png'));
    close(fig);

    % Envelope detection (x2 because SSB halves the message amplitude)
    envelope = abs(hilbert(s_ssb_tc));
    rx_tc = 2 * (envelope - DC_bias);
    rx_tc = to_audio_rate(rx_tc, Fs_high, Fs_orig);
    plot_time_freq(rx_tc, Fs_orig, 'SSB-TC envelope detection', ...
        fullfile(out_dir, '09_rx_ssb_tc.png'));
    play_signal(rx_tc, Fs_orig, play_audio);
end
