#!/usr/bin/env bash
set -euo pipefail

echo "Initializing Analog Communications Lab repository structure..."

# 1. Create directory hierarchy (MATLAB +package folders and output dirs)
mkdir -p data \
         +dsp \
         +exp1 \
         +exp2 \
         +exp3 \
         results/figures \
         results/audio \
         report

# 2. Keep empty data/results directories tracked in Git
touch data/.gitkeep results/figures/.gitkeep results/audio/.gitkeep

# 3. Create .gitignore to avoid binary/auto-save conflicts across branches
cat << 'EOF' > .gitignore
# MATLAB auto-save and temporary files
*.asv
*.m~
*.mat

# Generated artifacts (regenerated locally via main.m)
results/figures/*.png
results/audio/*.wav

# Large raw audio & final submission archive
data/*.wav
*.rar
*.zip
EOF

# 4. Create README.md with branch conventions
cat << 'EOF' > README.md
# Analog Communications MATLAB Lab (Fall 2026)

## Parallel Team Structure
- **Team 1 (`feat/dsp-core`)**: `config.m`, `+dsp/*`
- **Team 2 (`feat/exp1-dsb`)**: `+exp1/*` (DSB-SC & DSB-TC)
- **Team 3 (`feat/exp2-ssb`)**: `+exp2/*` (SSB-SC & SSB-TC)
- **Team 4 (`feat/exp3-fm`)**: `+exp3/*` (NBFM & WBFM)
- **Team 5 (`feat/report-qa`)**: `main.m`, `report/*`

## Quick Start (MATLAB)
1. Place the course audio file at `data/project_audio.wav`.
2. Run `main` from the repository root in MATLAB.
3. Inspect generated plots in `results/figures/` and audio in `results/audio/`.
EOF

# 5. Create shared configuration (config.m)
cat << 'EOF' > config.m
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
EOF

# 6. Create master entry point (main.m)
cat << 'EOF' > main.m
%% Analog Communications Lab - Master Execution Script
clear; clc; close all;

cfg = config();

% Load & preprocess shared baseband signal (48 kHz -> 4 kHz LPF -> 500 kHz)
[m_sim, t_sim, m_4k, m_raw] = dsp.load_baseband(cfg);

% Run all three experiments in sequence
exp1.run_exp1(m_sim, t_sim, m_4k, m_raw, cfg);
exp2.run_exp2(m_sim, t_sim, cfg);
exp3.run_exp3(m_sim, t_sim, cfg);

fprintf('All experiments completed. Figures and audio saved to results/.\n');
EOF

# 7. Create +dsp package stubs (Team 1)
cat << 'EOF' > +dsp/load_baseband.m
function [m_sim, t_sim, m_4k, m_raw] = load_baseband(cfg)
% LOAD_BASEBAND Reads audio, forces mono, applies 4 kHz ideal LPF, and resamples to Fs_sim.
    error('dsp.load_baseband not yet implemented by Team 1.');
end
EOF

cat << 'EOF' > +dsp/mock_baseband.m
function [m_sim, t_sim] = mock_baseband(cfg, duration_sec)
% MOCK_BASEBAND Generates synthetic multi-tone baseband (1 kHz + 3 kHz) at Fs_sim for parallel dev.
    if nargin < 2, duration_sec = 0.05; end
    t_sim = (0 : 1/cfg.Fs_sim : duration_sec - 1/cfg.Fs_sim).';
    m_sim = 0.6 * cos(2*pi*1e3*t_sim) + 0.4 * cos(2*pi*3e3*t_sim);
end
EOF

cat << 'EOF' > +dsp/ideal_lpf.m
function y = ideal_lpf(x, Fs, f_cutoff)
% IDEAL_LPF Frequency-domain brick-wall low-pass filter.
    error('dsp.ideal_lpf not yet implemented by Team 1.');
end
EOF

cat << 'EOF' > +dsp/ideal_bpf.m
function y = ideal_bpf(x, Fs, f_low, f_high)
% IDEAL_BPF Frequency-domain brick-wall bandpass filter (used for SSB LSB extraction).
    error('dsp.ideal_bpf not yet implemented by Team 1.');
end
EOF

cat << 'EOF' > +dsp/coherent_demod.m
function m_hat = coherent_demod(x, t_sim, Fc, Fs_sim, BW, df, dphi)
% COHERENT_DEMOD Synchronous product detector with optional frequency/phase offsets.
    if nargin < 6, df = 0; end
    if nargin < 7, dphi = 0; end
    error('dsp.coherent_demod not yet implemented by Team 1.');
end
EOF

cat << 'EOF' > +dsp/envelope_demod.m
function m_hat = envelope_demod(x, remove_dc)
% ENVELOPE_DEMOD Hilbert-based envelope detector with optional DC removal.
    if nargin < 2, remove_dc = true; end
    error('dsp.envelope_demod not yet implemented by Team 1.');
end
EOF

cat << 'EOF' > +dsp/plot_time_freq.m
function plot_time_freq(x, Fs, title_str, file_slug, cfg)
% PLOT_TIME_FREQ Saves standardized time-domain waveform + two-sided spectrum PNG.
    error('dsp.plot_time_freq not yet implemented by Team 1.');
end
EOF

cat << 'EOF' > +dsp/export_audio.m
function export_audio(x_sim, file_slug, cfg)
% EXPORT_AUDIO Downsamples 500 kHz -> 48 kHz, normalizes, saves .wav, and optionally plays sound.
    error('dsp.export_audio not yet implemented by Team 1.');
end
EOF

# 8. Create +exp1 package stubs (Team 2 - DSB)
cat << 'EOF' > +exp1/run_exp1.m
function run_exp1(m_sim, t_sim, m_4k, m_raw, cfg)
% RUN_EXP1 Executes Experiment 1 (DSB-SC and DSB-TC modulation & demodulation).
    fprintf('Running Experiment 1 (DSB)...\n');
end
EOF

cat << 'EOF' > +exp1/mod_dsb.m
function [s_dsb_sc, s_dsb_tc] = mod_dsb(m_sim, t_sim, Fc)
% MOD_DSB Generates DSB-SC and DSB-TC (Ac = 2*max(|m|), mu = 0.5).
    error('exp1.mod_dsb not yet implemented by Team 2.');
end
EOF

cat << 'EOF' > +exp1/analyze_dsb.m
function analyze_dsb(s_dsb_sc, s_dsb_tc, m_sim, t_sim, cfg)
% ANALYZE_DSB Runs envelope vs coherent, SNR sweep (0/10/30 dB), and freq/phase offset tests.
    error('exp1.analyze_dsb not yet implemented by Team 2.');
end
EOF

# 9. Create +exp2 package stubs (Team 3 - SSB)
cat << 'EOF' > +exp2/run_exp2.m
function run_exp2(m_sim, t_sim, cfg)
% RUN_EXP2 Executes Experiment 2 (SSB-SC & SSB-TC with ideal and Butterworth filters).
    fprintf('Running Experiment 2 (SSB)...\n');
end
EOF

cat << 'EOF' > +exp2/mod_ssb.m
function [s_ssb_ideal, s_ssb_butter, s_ssb_tc] = mod_ssb(m_sim, t_sim, cfg)
% MOD_SSB Generates LSB SSB-SC (ideal & 4th-order Butterworth) and ideal SSB-TC.
    error('exp2.mod_ssb not yet implemented by Team 3.');
end
EOF

cat << 'EOF' > +exp2/analyze_ssb.m
function analyze_ssb(s_ssb_ideal, s_ssb_butter, s_ssb_tc, m_sim, t_sim, cfg)
% ANALYZE_SSB Evaluates ideal vs Butterworth coherent demod, SNR sweep, and SSB-TC envelope.
    error('exp2.analyze_ssb not yet implemented by Team 3.');
end
EOF

# 10. Create +exp3 package stubs (Team 4 - FM)
cat << 'EOF' > +exp3/run_exp3.m
function run_exp3(m_sim, t_sim, cfg)
% RUN_EXP3 Executes Experiment 3 (NBFM & WBFM generation, spectra, and diff+ED demodulation).
    fprintf('Running Experiment 3 (FM)...\n');
end
EOF

cat << 'EOF' > +exp3/mod_fm.m
function [s_nbfm, s_wbfm] = mod_fm(m_sim, t_sim, cfg)
% MOD_FM Generates NBFM (beta << 1) and WBFM (beta > 1) via cumulative phase integration.
    error('exp3.mod_fm not yet implemented by Team 4.');
end
EOF

cat << 'EOF' > +exp3/demod_fm.m
function m_hat = demod_fm(s_fm, cfg)
% DEMOD_FM Demodulates FM using a differentiator (diff) followed by an envelope detector.
    error('exp3.demod_fm not yet implemented by Team 4.');
end
EOF

# 11. Create report placeholders (Team 5)
cat << 'EOF' > report/main_report.tex
\documentclass[12pt,a4paper]{article}
\usepackage{graphicx}
\graphicspath{{../results/figures/}}
\begin{document}
\title{Analog Communications MATLAB Assignment (Fall 2026)}
\maketitle
% Team 5: Link figures from ../results/figures/ here
\end{document}
EOF

cat << 'EOF' > report/package_submission.ps1
# Run from repo root after compiling main_report.pdf
$ArchiveName = "Group_AnalogLab_Fall26.rar"
Write-Host "Verify main_report.pdf is inside report/ and no ammod/amdemod calls exist before archiving."
EOF

echo "Done! Repository structure created successfully."