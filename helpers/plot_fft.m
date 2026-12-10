function fig = plot_fft(x, Fs, plot_title, x_lim_khz)
% =========================================================================
% Reusable Spectrum Plotter
% =========================================================================
% INPUTS:
%   x          : signal vector
%   Fs         : sampling frequency in Hz
%   plot_title : title string for the plot
%   x_lim_khz  : optional [min_kHz, max_kHz] for xlim (e.g. [-120, 120])
%
% WHAT TO WRITE HERE:
% 1. Force column vector: x = x(:); N = length(x);
% 2. Compute centered magnitude spectrum: X = abs(fftshift(fft(x))) / N;
% 3. Build frequency axis in kHz: f_khz = linspace(-Fs/2, Fs/2, N)' / 1e3;
% 4. Open a figure (visible off is fine for batch runs) and plot(f_khz, X).
% 5. Add grid on, xlabel('Frequency (kHz)'), ylabel('Magnitude'), title(plot_title).
% 6. If x_lim_khz is provided and not empty, apply xlim(x_lim_khz).
% 7. Return fig handle so the caller can pass it to save_fig(...).
% =========================================================================

% TODO: implement spectrum plotting

end
