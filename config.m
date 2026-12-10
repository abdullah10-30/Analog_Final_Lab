function cfg = config()
% CONFIG Single source of truth for simulation parameters and paths.
    cfg.audio_path  = fullfile('data', 'project_audio.wav');
    cfg.Fs_audio    = 48e3;          % Original audio sampling rate (48 kHz)
    cfg.BW          = 4e3;           % Baseband cutoff frequency (4 kHz)
    cfg.Fc          = 100e3;         % Carrier frequency (100 kHz)
    cfg.Fs_sim      = 5 * cfg.Fc;    % Simulation sampling rate (500 kHz)
    cfg.snr_list    = [0, 10, 30];   % Required SNR test points (dB)
    cfg.play_audio  = false;         % Set true to play audio via sound() during run
    cfg.fig_dir     = fullfile('results', 'figures');
    cfg.wav_dir     = fullfile('results', 'audio');
end
