function dsb_coherent(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio)
% DSB_COHERENT Experiment 1 (Steps 8 - 10): Coherent Detection of DSB-SC.
%   Tests coherent demodulation with AWGN (0, 10, 30 dB), a receiver
%   frequency error (100.1 kHz), and a receiver phase error (20 degrees).

    m_up = m_up(:);
    t_up = t_up(:);

    % Generate clean DSB-SC modulated signal
    s_sc = m_up .* cos(2 * pi * Fc * t_up);

    % Exact resampling ratio for downsampling back to Fs_orig (48 kHz)
    g = gcd(round(Fs_high), round(Fs_orig));
    p = round(Fs_high) / g;   % 125
    q = round(Fs_orig) / g;   % 12

    % Clean baseband reference at Fs_orig for error calculation
    m_ref = resample(m_up, q, p);

    % =====================================================================
    % STEP 8: Coherent Detection with AWGN (SNR = 0, 10, 30 dB)
    % =====================================================================
    local_carrier = 2 * cos(2 * pi * Fc * t_up);

    for idx = 1 : length(SNRs)
        snr_val = SNRs(idx);

        % Pass DSB-SC through AWGN channel
        r_noisy = add_awgn(s_sc, snr_val);

        % Coherent demodulation: multiply by 2*cos(2*pi*Fc*t) + 4 kHz LPF
        v = r_noisy .* local_carrier;
        r_lpf = ideal_filter(v, Fs_high, 'low', BW);

        % Downsample to 48 kHz for plotting & playback
        rec = resample(r_lpf, q, p);

        prefix = sprintf('%02d_dsb_coh_snr%d', 7 + idx, snr_val);

        fig_t = plot_time_signal(rec, Fs_orig, ...
            sprintf('DSB-SC Coherent Detection (SNR = %d dB) - Time Domain', snr_val));
        save_fig(fig_t, 'exp1', [prefix, '_time']);

        fig_f = plot_fft(rec, Fs_orig, ...
            sprintf('DSB-SC Coherent Detection (SNR = %d dB) - Spectrum', snr_val), [-10, 10]);
        save_fig(fig_f, 'exp1', [prefix, '_spectrum']);

        if play_audio
            fprintf('Playing DSB-SC Coherent Detection at SNR = %d dB...\n', snr_val);
            sound(rec / max(1, max(abs(rec))), Fs_orig);
            pause(length(rec) / Fs_orig + 0.5);
        end
    end

    % =====================================================================
    % STEP 9: Frequency Error (F_rx = 100.1 kHz instead of 100 kHz)
    % =====================================================================
    F_rx = 100.1e3;  % +100 Hz offset -> causes beat effect: m(t)*cos(2*pi*100*t)
    v_ferr = s_sc .* (2 * cos(2 * pi * F_rx * t_up));
    r_ferr_lpf = ideal_filter(v_ferr, Fs_high, 'low', BW);
    rec_ferr = resample(r_ferr_lpf, q, p);

    % Quantify distortion against clean baseband reference
    freq_err_rmse = sqrt(mean((m_ref - rec_ferr).^2));
    fprintf('Step 9 (Freq Error 100.1 kHz) RMSE vs original = %.5f\n', freq_err_rmse);

    fig_ft = plot_time_signal(rec_ferr, Fs_orig, ...
        'DSB-SC Coherent Detection with Freq Error (100.1 kHz) - Time Domain');
    save_fig(fig_ft, 'exp1', '11_dsb_coh_freq_err_time');

    fig_ff = plot_fft(rec_ferr, Fs_orig, ...
        'DSB-SC Coherent Detection with Freq Error (100.1 kHz) - Spectrum', [-10, 10]);
    save_fig(fig_ff, 'exp1', '11_dsb_coh_freq_err_spectrum');

    if play_audio
        fprintf('Playing DSB-SC Coherent Detection with 100.1 kHz Freq Error...\n');
        sound(rec_ferr / max(1, max(abs(rec_ferr))), Fs_orig);
        pause(length(rec_ferr) / Fs_orig + 0.5);
    end

    % =====================================================================
    % STEP 10: Phase Error (20 degrees)
    % =====================================================================
    phi_err = 20 * pi / 180;  % 20 degrees in radians -> attenuates by cos(20 deg)
    v_perr = s_sc .* (2 * cos(2 * pi * Fc * t_up + phi_err));
    r_perr_lpf = ideal_filter(v_perr, Fs_high, 'low', BW);
    rec_perr = resample(r_perr_lpf, q, p);

    phase_err_rmse = sqrt(mean((m_ref - rec_perr).^2));
    fprintf('Step 10 (Phase Error 20 deg) RMSE vs original = %.5f (scale = cos(20 deg) = %.4f)\n', ...
            phase_err_rmse, cos(phi_err));

    fig_pt = plot_time_signal(rec_perr, Fs_orig, ...
        'DSB-SC Coherent Detection with Phase Error (20 deg) - Time Domain');
    save_fig(fig_pt, 'exp1', '12_dsb_coh_phase_err_time');

    fig_pf = plot_fft(rec_perr, Fs_orig, ...
        'DSB-SC Coherent Detection with Phase Error (20 deg) - Spectrum', [-10, 10]);
    save_fig(fig_pf, 'exp1', '12_dsb_coh_phase_err_spectrum');

    if play_audio
        fprintf('Playing DSB-SC Coherent Detection with 20 deg Phase Error...\n');
        sound(rec_perr / max(1, max(abs(rec_perr))), Fs_orig);
        pause(length(rec_perr) / Fs_orig + 0.5);
    end

    fprintf('Exp 1 (Part 2 - Coherent Detection) complete.\n');
end

% --- Local helper to keep time-domain plotting concise ---
function fig = plot_time_signal(x, Fs, plot_title)
    t = (0 : length(x) - 1)' / Fs;
    fig = figure('Visible', 'off');
    plot(t, x);
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title(plot_title);
end