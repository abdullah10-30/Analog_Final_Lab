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
