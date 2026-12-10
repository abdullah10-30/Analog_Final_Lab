function fm_lab(m_up, t_up, Fc, Fs_high, Fs_orig, play_audio) % == == == == ==
    == == == == == == == == == == == == == == == == == == == == == == == == ==
    == == == == == ==
    = % Experiment 3 : Frequency Modulation(NBFM & WBFM) %
                       Covers Procedure Steps 2 -
          4(Step 1 comes from prepare_audio) %
      == == == == == == == == == == == == == == == == == == == == == == == == ==
      == == == == == == == == == == ==
    = % NOTE : Check the argument order in main.m when calling fm_lab so Fs_orig
      % and play_audio match !% %
      WHAT TO WRITE HERE
    : %
      1. Compute the running integral of the message signal : % m_int =
          cumsum(m_up) / Fs_high;
% % 2. STEP 2 & 3 - Generate NBFM and WBFM at Fc = 100 kHz(Fs = 5 * Fc)
    : % -Formula : s_fm = A * cos(2 * pi * Fc * t_up + kf * m_int);
%      (Remember: NBFM requires peak phase deviation beta << 1 rad,
%       while WBFM requires beta >> 1 rad, where beta = kf * max(|m_int|)
%       or kf * max(|m|) / (2*pi*BW).)
%    - Pick a small kf for NBFM (e.g., so max(|kf * m_int|) <= 0.1 - 0.2 rad)
%      and a larger kf for WBFM (e.g., beta >= 5, while keeping total Carson
%      bandwidth well below Fs_high/2 = 250 kHz so it doesn't alias).
%    - Plot and save BOTH spectra (NBFM and WBFM) into plots/exp3/.
%    - Document the NBFM/WBFM condition and spectrum observations (similarity
%      between NBFM and AM vs wider bandwidth of WBFM) in report/exp3_notes.md.
%
% 3. STEP 4 - Demodulate NBFM and WBFM (no noise) using Differentiator + ED:
%    - Differentiate: s_diff = [diff(s_fm); 0] * Fs_high;
%      (appending 0 keeps vector length identical)
%    - Envelope detect: m_rec = abs(hilbert(s_diff));
%    - Remove the DC offset caused by the carrier frequency:
%         m_rec = m_rec - mean(m_rec);
%    - Downsample back to Fs_orig (resample(..., 12, 125)) before plotting
%      time waveforms and playing audio.
%    - Plot and save the recovered time waveforms (and spectra if helpful)
%      for both NBFM and WBFM into plots/exp3/.
% =========================================================================

% TODO: implement Experiment 3 Steps 2 - 4

end
