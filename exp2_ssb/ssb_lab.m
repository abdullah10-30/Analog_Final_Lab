function ssb_lab(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio)
% Experiment 2: Single Sideband Modulation (SSB-SC and SSB-TC)
% Covers DSB-SC generation, ideal and 4th-order Butterworth LSB filtering,
% coherent detection (clean and noisy), and SSB-TC envelope detection.

    m_up = m_up(:);
    t_up = t_up(:);

    % Exact integer ratio for downsampling back to 48 kHz (12/125)
    g = gcd(round(Fs_high), round(Fs_orig));
    p = round(Fs_high) / g;
    q = round(Fs_orig) / g;

    carrier = cos(2 * pi * Fc * t_up);

    s_dsb = m_up .* carrier;
    fig = plot_fft(s_dsb, Fs_high, 'DSB-SC Spectrum (Fc = 100 kHz)', [-120, 120]);
    save_fig(fig, 'exp2', '01_dsb_sc_spectrum');

    % Ideal SSB-SC: keep only the lower sideband [96, 100] kHz
    s_ssb = ideal_filter(s_dsb, Fs_high, 'bandpass', [Fc - BW, Fc]);
    fig = plot_fft(s_ssb, Fs_high, 'Ideal SSB-SC (LSB) Spectrum', [-120, 120]);
    save_fig(fig, 'exp2', '02_ssb_ideal_lsb_spectrum');

    % Coherent detection of ideal SSB-SC without noise 
    % Factor of 4 compensates for dropping one sideband (1/2) and mixing (1/2)
    v_ideal = s_ssb .* (4 * carrier);
    rx_ideal = ideal_filter(v_ideal, Fs_high, 'low', BW);
    rx_ideal = resample(rx_ideal, q, p);

    save_fig(plot_time(rx_ideal, Fs_orig, 'Ideal SSB-SC Coherent (Time)'), ...
             'exp2', '03_ssb_ideal_rx_time');
    save_fig(plot_fft(rx_ideal, Fs_orig, 'Ideal SSB-SC Coherent (Spectrum)', [-10, 10]), ...
             'exp2', '03_ssb_ideal_rx_spectrum');
    play_if_enabled(rx_ideal, Fs_orig, play_audio, 'Ideal SSB-SC (no noise)');

    % Practical 4th-order Butterworth filter 
    % Using a 4th-order LPF at Fc removes the USB cleanly without narrowband IIR instability
    [b_tx, a_tx] = butter(4, Fc / (Fs_high / 2), 'low');
    s_ssb_butter = filter(b_tx, a_tx, s_dsb);
    save_fig(plot_fft(s_ssb_butter, Fs_high, 'Butterworth SSB-SC Spectrum', [-120, 120]), ...
             'exp2', '04_ssb_butter_lsb_spectrum');

    % Coherent receiver using a 4th-order Butterworth LPF at BW = 4 kHz
    v_butter = s_ssb_butter .* (4 * carrier);
    [b_rx, a_rx] = butter(4, BW / (Fs_high / 2), 'low');
    rx_butter = filter(b_rx, a_rx, v_butter);
    rx_butter = resample(rx_butter, q, p);

    save_fig(plot_time(rx_butter, Fs_orig, 'Butterworth SSB-SC Coherent (Time)'), ...
             'exp2', '05_ssb_butter_rx_time');
    save_fig(plot_fft(rx_butter, Fs_orig, 'Butterworth SSB-SC Coherent (Spectrum)', [-10, 10]), ...
             'exp2', '05_ssb_butter_rx_spectrum');
    play_if_enabled(rx_butter, Fs_orig, play_audio, 'Butterworth SSB-SC (no noise)');

    % Ideal SSB-SC coherent detection under AWGN 
    for idx = 1 : length(SNRs)
        snr_val = SNRs(idx);

        s_noisy = add_awgn(s_ssb, snr_val);
        v_noisy = s_noisy .* (4 * carrier);
        rx_noisy = ideal_filter(v_noisy, Fs_high, 'low', BW);
        rx_noisy = resample(rx_noisy, q, p);

        prefix = sprintf('%02d_ssb_snr%d', 5 + idx, snr_val);
        save_fig(plot_time(rx_noisy, Fs_orig, sprintf('SSB-SC Coherent, SNR = %d dB (Time)', snr_val)), ...
                 'exp2', [prefix, '_time']);
        save_fig(plot_fft(rx_noisy, Fs_orig, sprintf('SSB-SC Coherent, SNR = %d dB (Spectrum)', snr_val), [-10, 10]), ...
                 'exp2', [prefix, '_spectrum']);
        play_if_enabled(rx_noisy, Fs_orig, play_audio, sprintf('SSB-SC at SNR = %d dB', snr_val));
    end

    % Ideal SSB-TC and envelope detection without noise
    % Adding the carrier directly to ideal LSB avoids clipping the carrier bin at Fc
    dc_bias = 2 * max(abs(m_up));
    s_ssb_tc = s_ssb + dc_bias * carrier;

    save_fig(plot_fft(s_ssb_tc, Fs_high, 'SSB-TC Spectrum (Fc = 100 kHz)', [-120, 120]), ...
             'exp2', '09_ssb_tc_spectrum');

    % Zoom into 2 ms around the loudest peak so the carrier envelope is visible
    [~, peak_idx] = max(abs(m_up));
    win = max(1, peak_idx - 500) : min(length(s_ssb_tc), peak_idx + 500);
    fig_wf = figure('Visible', 'off');
    plot(t_up(win), s_ssb_tc(win));
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title('SSB-TC Transmitted Waveform (2 ms Zoom)');
    save_fig(fig_wf, 'exp2', '09_ssb_tc_waveform');

    % Envelope detection: subtract DC bias, scale by 2 for SSB amplitude, then downsample
    env = abs(hilbert(s_ssb_tc));
    rx_tc = resample(2 * (env - dc_bias), q, p);
    rx_tc = rx_tc - mean(rx_tc); % drop small residual DC from envelope distortion

    save_fig(plot_time(rx_tc, Fs_orig, 'SSB-TC Envelope Detector (Time)'), ...
             'exp2', '10_ssb_tc_ed_time');
    play_if_enabled(rx_tc, Fs_orig, play_audio, 'SSB-TC Envelope Detector');

    fprintf('Exp 2 (SSB) complete.\n');
end


function fig = plot_time(x, Fs, plot_title)
    t = (0 : length(x) - 1)' / Fs;
    fig = figure('Visible', 'off');
    plot(t, x);
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title(plot_title);
end

function play_if_enabled(x, Fs, play_audio, label)
    if ~play_audio
        return;
    end
    fprintf('Playing %s...\n', label);
    sound(x / max(1, max(abs(x))), Fs);
    pause(length(x) / Fs + 0.5);
end