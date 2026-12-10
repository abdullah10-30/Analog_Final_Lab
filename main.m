
clear; clc; close all;

addpath('helpers', 'exp1_dsb', 'exp2_ssb', 'exp3_fm');


audio_path = fullfile('audio', 'eric.wav');
BW         = 4e3;      
Fc         = 100e3;     
Fs_high    = 5 * Fc;   
SNRs       = [0, 10, 30];
play_audio = false;     


[m_filt, Fs_orig, m_up, t_up] = prepare_audio(audio_path, BW, Fs_high, play_audio);

% --- Experiments (uncomment each line as it gets implemented) ---
% dsb_envelope(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio);
% dsb_coherent(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio);
% ssb_lab(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio);
% fm_lab(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio);

fprintf('Done! Check the plots/ folder for saved figures.\n');