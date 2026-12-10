function fm_lab(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio)
% fm_lab.m
% Experiment 3: Frequency Modulation (NBFM & WBFM)
% Person A Workload: Steps 1, 2, and 3 (Signal generation and spectra).
% Step 4 (Demodulation) is handled by Person B.

    % STEP 1: Compute the running integral of the message
    
    % We use cumsum to integrate the discrete signal, then divide by Fs_high 
    % to convert the sum into an actual time integral.
    m_int = cumsum(m_up) / Fs_high;
    
    % It's good practice to remove any DC drift. If the message has a slight 
    % DC offset, the integral will ramp up infinitely and mess up our phase deviation.
    m_int = m_int - mean(m_int);
    
    fprintf('Max amplitude of m_int: %.4f\n', max(abs(m_int)));

    % Generate NBFM and WBFM, then plot

    % We need to pick kf based on the peak phase deviation (beta).
    % beta = kf * max(|m_int|). 
    
    % For NBFM, we want beta to be very small (rule of thumb: <= 0.2 rad).
    % Let's target beta = 0.1 to be safe.
    beta_nb = 0.1;
    kf_nb = beta_nb / max(abs(m_int));
    
    % For WBFM, we want beta to be large (>= 5). 
    % Let's use beta = 10 so the spectrum looks visibly wide.
    beta_wb = 10;
    kf_wb = beta_wb / max(abs(m_int));
    
    % Check Carson's Rule to make sure the WBFM signal doesn't alias.
    % Carson BW = 2 * (beta + 1) * B. Here B (audio BW) is 4 kHz.
    B_audio = 4e3;
    carson_bw = 2 * (beta_wb + 1) * B_audio;
    fprintf('WBFM Carson BW is %.1f kHz. Nyquist limit is %.1f kHz.\n', carson_bw/1e3, Fs_high/2/1e3);
    
    % Safety check: if Carson BW is too big, it will overlap and alias.
    if carson_bw >= (Fs_high / 2)
        error('WBFM bandwidth is too wide! It will alias. Lower beta_wb.');
    end

    % Generate the FM signals using the standard FM equation
    A = 1; % Carrier amplitude
    s_nbfm = A * cos(2*pi*Fc*t_up + kf_nb * m_int);
    s_wbfm = A * cos(2*pi*Fc*t_up + kf_wb * m_int);

    % Make sure the plots directory exists
    if ~exist('plots/exp3', 'dir')
        mkdir('plots/exp3');
    end

    % Prepare the frequency axis for plotting (converted to kHz)
    N = length(s_nbfm);
    f_axis = (-N/2 : N/2-1) * (Fs_high / N) / 1e3; 

    % --- Plot NBFM Spectrum ---
    X_nb = fftshift(fft(s_nbfm));
    X_nb_mag = abs(X_nb) / N;
    X_nb_mag = X_nb_mag / max(X_nb_mag); % Normalize to 0 dB peak
    
    fig1 = figure('Visible', 'off');
    plot(f_axis, 20*log10(X_nb_mag + 1e-12));
    xlim([-250 250]); ylim([-80 5]);
    xlabel('Frequency (kHz)'); ylabel('Magnitude (dB)');
    title('NBFM Spectrum (\beta \approx 0.1)');
    grid on;
    saveas(fig1, 'plots/exp3/nbfm_spectrum.png');
    close(fig1);

    % --- Plot WBFM Spectrum ---
    X_wb = fftshift(fft(s_wbfm));
    X_wb_mag = abs(X_wb) / N;
    X_wb_mag = X_wb_mag / max(X_wb_mag); 
    
    fig2 = figure('Visible', 'off');
    plot(f_axis, 20*log10(X_wb_mag + 1e-12));
    xlim([-250 250]); ylim([-80 5]);
    xlabel('Frequency (kHz)'); ylabel('Magnitude (dB)');
    title('WBFM Spectrum (\beta \approx 10)');
    grid on;
    saveas(fig2, 'plots/exp3/wbfm_spectrum.png');
    close(fig2);

    % --- Plot Zoomed NBFM Spectrum ---
    % Zooming in proves NBFM looks just like AM (carrier + 2 sidebands)
    fig3 = figure('Visible', 'off');
    plot(f_axis, 20*log10(X_nb_mag + 1e-12));
    xlim([95 105]); ylim([-60 5]);
    xlabel('Frequency (kHz)'); ylabel('Magnitude (dB)');
    title('NBFM Zoom: AM-like Carrier and Sidebands');
    grid on;
    saveas(fig3, 'plots/exp3/nbfm_zoom.png');
    close(fig3);

    % ---------------------------------------------------------------------
    % HANDOFF TO PERSON B
    % ---------------------------------------------------------------------
    % Save the generated signals to a .mat file so Person B can load them
    % in their demodulation script without having to re-run your generation code.
    save('plots/exp3/fm_signals.mat', 's_nbfm', 's_wbfm', 'm_int', ...
         'kf_nb', 'kf_wb', 't_up', 'Fc', 'Fs_high', 'Fs_orig');
    
    disp('Person A: FM signals generated and saved successfully.');

    % Optional: Play the FM signals to hear what they sound like
    if play_audio
        disp('Playing NBFM...');
        sound(s_nbfm, Fs_high);
        pause(length(s_nbfm)/Fs_high + 0.5);
        
        disp('Playing WBFM...');
        sound(s_wbfm, Fs_high);
        pause(length(s_wbfm)/Fs_high + 0.5);
    end
end