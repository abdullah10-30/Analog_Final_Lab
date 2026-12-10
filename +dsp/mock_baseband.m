function [m_sim, t_sim] = mock_baseband(cfg, duration_sec)
% MOCK_BASEBAND Generates synthetic multi-tone baseband (1 kHz + 3 kHz) at Fs_sim for parallel dev.
    if nargin < 2, duration_sec = 0.05; end
    t_sim = (0 : 1/cfg.Fs_sim : duration_sec - 1/cfg.Fs_sim).';
    m_sim = 0.6 * cos(2*pi*1e3*t_sim) + 0.4 * cos(2*pi*3e3*t_sim);
end
