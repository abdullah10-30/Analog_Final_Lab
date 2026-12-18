function fm_lab(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio)
% Experiment 3: Frequency Modulation (NBFM and WBFM)
% Generates NBFM and WBFM at Fc = 100 kHz (Fs = 5*Fc), plots their spectra,
% and demodulates both (no noise) using a differentiator + envelope detector.

    m_up = m_up(:);
    t_up = t_up(:);

    % Baseband message bandwidth (4 kHz from prepare_audio)
    BW = 4e3;
        %ana esmy 7oda el gen w ba7eb zeina
    % Exact integer ratio for downsampling back to 48 kHz (12/125)
    g = gcd(round(Fs_high), round(Fs_orig));
    p = round(Fs_high) / g;
    q = round(Fs_orig) / g;

    % Remove any tiny DC bias before integrating so phase does not drift linearly
    m_zero = m_up - mean(m_up);
    m_int = cumsum(m_zero) / Fs_high;

    peak_m   = max(abs(m_zero));
    peak_int = max(abs(m_int));

   
    % Choose kf values for NBFM and WBFM (Steps 2 & 3)
    %    - NBFM condition: max(|kf * integral(m)|) << 1 rad  (chosen = 0.2 rad)
    %    - WBFM condition: beta = delta_f / BW >> 1          (chosen beta = 5)
    %      Carson BW = 2*(delta_f + BW) = 48 kHz -> stays well inside [0, 250] kHz
    kf_nb = 0.2 / peak_int;
    beta_wb_target = 5;
    delta_f_wb = beta_wb_target * BW;            % 20 kHz peak frequency deviation
    kf_wb = (2 * pi * delta_f_wb) / peak_m;

    delta_f_nb = (kf_nb * peak_m) / (2 * pi);
    max_phi_nb = kf_nb * peak_int;
    max_phi_wb = kf_wb * peak_int;

    fprintf('NBFM: kf = %.1f rad/(s*V) | delta_f = %.1f Hz | max|phi| = %.2f rad\n', ...
            kf_nb, delta_f_nb, max_phi_nb);
    fprintf('WBFM: kf = %.1f rad/(s*V) | delta_f = %.1f kHz | beta = %.1f | max|phi| = %.1f rad\n', ...
            kf_wb, delta_f_wb / 1e3, beta_wb_target, max_phi_wb);

    % Generate NBFM & WBFM signals and plot their spectra (Step 2)
    s_nbfm = cos(2 * pi * Fc * t_up + kf_nb * m_int);
    s_wbfm = cos(2 * pi * Fc * t_up + kf_wb * m_int);

    save_fig(plot_fft(s_nbfm, Fs_high, 'NBFM Signal Spectrum (Fc = 100 kHz)', [-120, 120]), ...
             'exp3', '01_nbfm_spectrum');
    save_fig(plot_fft(s_wbfm, Fs_high, 'WBFM Signal Spectrum (Fc = 100 kHz)', [-160, 160]), ...
             'exp3', '02_wbfm_spectrum');

    % Demodulate NBFM & WBFM via Differentiator + ED, no noise (Step 4)
    rx_nbfm = fm_demod_diff_ed(s_nbfm, kf_nb, Fc, Fs_high, q, p);
    rx_wbfm = fm_demod_diff_ed(s_wbfm, kf_wb, Fc, Fs_high, q, p);

    save_fig(plot_time(rx_nbfm, Fs_orig, 'Demodulated NBFM Signal (Time)'), ...
             'exp3', '03_nbfm_rx_time');
    save_fig(plot_fft(rx_nbfm, Fs_orig, 'Demodulated NBFM Signal (Spectrum)', [-10, 10]), ...
             'exp3', '03_nbfm_rx_spectrum');
    play_if_enabled(rx_nbfm, Fs_orig, play_audio, 'Demodulated NBFM');

    save_fig(plot_time(rx_wbfm, Fs_orig, 'Demodulated WBFM Signal (Time)'), ...
             'exp3', '04_wbfm_rx_time');
    save_fig(plot_fft(rx_wbfm, Fs_orig, 'Demodulated WBFM Signal (Spectrum)', [-10, 10]), ...
             'exp3', '04_wbfm_rx_spectrum');
    play_if_enabled(rx_wbfm, Fs_orig, play_audio, 'Demodulated WBFM');

    fprintf('Exp 3 (FM) complete.\n');
end



function m_rec = fm_demod_diff_ed(s_fm, kf, Fc, Fs_high, q, p)
    % Differentiate FM signal to convert frequency variations into amplitude variations
    s_diff = diff(s_fm) * Fs_high;

    % Envelope detection using analytic signal
    env = abs(hilbert(s_diff));

    % Suppress 10 ms circular-FFT boundary transients from hilbert before removing DC
    edge = min(round(0.01 * Fs_high), floor(length(env) / 20));
    dc_level = mean(env(edge + 1 : end - edge));
    env(1 : edge) = dc_level;
    env(end - edge + 1 : end) = dc_level;

    % Remove carrier DC offset and undo discrete-differentiator gain (kf * cos(pi*Fc/Fs))
    scale = kf * cos(pi * Fc / Fs_high);
    m_rec_high = (env - dc_level) / scale;

    % Downsample back to 48 kHz for plotting and audio playback
    m_rec = resample(m_rec_high, q, p);
    m_rec = m_rec - mean(m_rec);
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