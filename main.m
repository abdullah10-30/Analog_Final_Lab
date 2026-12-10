% =========================================================================
% Analog Communications Lab - Main Runner
% =========================================================================
% WHAT TO WRITE HERE:
% 1. Add all subfolders (helpers, exp1_dsb, exp2_ssb, exp3_fm) to the MATLAB path
%    using addpath(...).
% 2. Define the shared lab constants right here (no separate config file):
%       audio_path = fullfile('audio', 'eric.wav'); % change to actual filename
%       BW         = 4e3;        % 4 kHz baseband bandwidth
%       Fc         = 100e3;      % 100 kHz carrier frequency
%       Fs_high    = 5 * Fc;     % 500 kHz simulation sampling rate
%       SNRs       = [0, 10, 30];
%       play_audio = false;      % set true only when testing sound manually
% 3. Call prepare_audio(audio_path, BW, Fs_high, play_audio) once to get:
%       [m_filt, Fs_orig, m_up, t_up]
% 4. Call each experiment function in order:
%       dsb_envelope(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio);
%       dsb_coherent(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio);
%       ssb_lab(m_up, t_up, Fc, Fs_high, Fs_orig, BW, SNRs, play_audio);
%       fm_lab(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio);
%
% NOTE FOR MATLAB ONLINE:
% - Keep play_audio = false during full runs so sounds do not overlap.
% - Clear heavy variables or keep everything inside functions so RAM stays low.
% =========================================================================

clear; clc; close all;

addpath('helpers', 'exp1_dsb', 'exp2_ssb', 'exp3_fm');

% TODO: set constants and call the functions below
