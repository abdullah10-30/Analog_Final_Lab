function dsb_envelope(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio)
    % DSB_ENVELOPE Experiment 1 (Steps 5 - 7): DSB-SC & DSB-TC + Envelope Detection.
    %   Generates both DSB-SC and DSB-TC (modulation index = 0.5), plots their
    %   spectra, demodulates both using an envelope detector (no noise),
    %   downsamples back to Fs_orig, plots time waveforms, and plays audio.
    
    % Ensure column vectors to prevent accidental N-by-N matrix expansion
    m_up = m_up(:);
    t_up = t_up(:);
    
    % --- Step 5: Generate DSB-SC and DSB-TC at Fc = 100 kHz ---
    carrier = cos(2 * pi * Fc * t_up);
    
    % DSB-SC (Suppressed Carrier)
    s_sc = m_up .* carrier;
    
    % DSB-TC (Transmitted Carrier) with DC bias = 2 * max(|m|) => mu = 0.5
    A_dc = 2 * max(abs(m_up));
    s_tc = (A_dc + m_up) .* carrier;
    
    % Plot & save modulated spectra (double-sided around +/- 100 kHz)
    fig1 = plot_fft(s_sc, Fs_high, 'DSB-SC Modulated Signal Spectrum (Fc = 100 kHz)', [-120, 120]);
    save_fig(fig1, 'exp1', '04_dsb_sc_spectrum');
    
    fig2 = plot_fft(s_tc, Fs_high, 'DSB-TC Modulated Signal Spectrum (Fc = 100 kHz, \mu = 0.5)', [-120, 120]);
    save_fig(fig2, 'exp1', '05_dsb_tc_spectrum');
    
    % --- Step 6: Envelope Detection (No Noise) ---
    env_sc = abs(hilbert(s_sc));
    env_tc = abs(hilbert(s_tc)) - A_dc;  % Remove added DC bias to recover m(t)
    
    % --- Step 7: Downsample back to Fs_orig (48 kHz), Plot & Play Back ---
    g = gcd(round(Fs_high), round(Fs_orig));
    p = round(Fs_high) / g;   % 125
    q = round(Fs_orig) / g;   % 12
    
    rec_sc = resample(env_sc, q, p);
    rec_tc = resample(env_tc, q, p);
    
    % Remove any tiny residual DC offset on DSB-TC after resampling
    rec_tc = rec_tc - mean(rec_tc);
    
    t_rec_sc = (0 : length(rec_sc) - 1)' / Fs_orig;
    t_rec_tc = (0 : length(rec_tc) - 1)' / Fs_orig;
    
    % Plot & save received DSB-SC time waveform (shows full-wave rectification |m(t)|)
    fig3 = figure('Visible', 'off');
    plot(t_rec_sc, rec_sc);
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title('Received DSB-SC Signal via Envelope Detector (Time Domain)');
    save_fig(fig3, 'exp1', '06_dsb_sc_ed_time');
    
    % Plot & save received DSB-TC time waveform (cleanly recovered message)
    fig4 = figure('Visible', 'off');
    plot(t_rec_tc, rec_tc);
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title('Received DSB-TC Signal via Envelope Detector (Time Domain)');
    save_fig(fig4, 'exp1', '07_dsb_tc_ed_time');
    
    % Play back received signals if enabled
    if play_audio
        fprintf('Playing Envelope-Detected DSB-SC (expect heavy distortion)...\n');
        sc_play = rec_sc - mean(rec_sc); % remove DC to avoid speaker click
        sound(sc_play / max(1, max(abs(sc_play))), Fs_orig);
        pause(length(rec_sc) / Fs_orig + 0.5);
    
        fprintf('Playing Envelope-Detected DSB-TC (expect clear audio)...\n');
        sound(rec_tc / max(1, max(abs(rec_tc))), Fs_orig);
        pause(length(rec_tc) / Fs_orig + 0.5);
    end
    
    fprintf('Exp 1 (Part 1 - Envelope Detection) complete.\n');
end