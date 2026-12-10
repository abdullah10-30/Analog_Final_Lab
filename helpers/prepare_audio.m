function [m_filt, Fs_orig, m_up, t_up] = prepare_audio(audio_path, BW, Fs_high, play_audio)

    [m, Fs_orig] = audioread(audio_path);
    m = m(:, 1);   
    m = m(:);      
    fprintf('Loaded "%s" | Fs = %d Hz | Duration = %.2f s | Samples = %d\n', ...
        audio_path, Fs_orig, length(m) / Fs_orig, length(m));
    
    fig1 = plot_fft(m, Fs_orig, 'Original Audio Signal Spectrum', [-Fs_orig/2e3, Fs_orig/2e3]);
    save_fig(fig1, 'exp1', '01_original_spectrum');
    
    
    m_filt = ideal_filter(m, Fs_orig, 'low', BW);
    
    fig2 = plot_fft(m_filt, Fs_orig, 'Filtered Audio Spectrum (Ideal 4 kHz LPF)', [-10, 10]);
    save_fig(fig2, 'exp1', '02_filtered_spectrum');
    
    t_orig = (0 : length(m_filt) - 1)' / Fs_orig;
    fig3 = figure('Visible', 'off');
    plot(t_orig, m_filt);
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title('Filtered Audio Signal (Time Domain, BW = 4 kHz)');
    save_fig(fig3, 'exp1', '03_filtered_time');
    
    % --- Step 4: Play back filtered audio if enabled ---
    if play_audio
        % Normalize only if Gibbs overshoot exceeds [-1, 1] to avoid clipping
        peak_val = max(1, max(abs(m_filt)));
        sound(m_filt / peak_val, Fs_orig);
        pause(length(m_filt) / Fs_orig + 0.5);
    end
    
    g = gcd(round(Fs_high), round(Fs_orig));
    p = round(Fs_high) / g;
    q = round(Fs_orig) / g;
    
    m_up = resample(m_filt, p, q);
    m_up = m_up(:);
    t_up = (0 : length(m_up) - 1)' / Fs_high;
    
    fprintf('Upsampled to %d Hz (ratio %d/%d) | Samples = %d\n', ...
        Fs_high, p, q, length(m_up));
end