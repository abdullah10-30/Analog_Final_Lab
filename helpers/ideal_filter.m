function y = ideal_filter(x, Fs, filter_type, cutoff)
% =========================================================================
% Ideal Frequency-Domain Filter (Low-Pass and Band-Pass)
% =========================================================================
% INPUTS:
%   x           : input signal (column vector)
%   Fs          : sampling frequency in Hz
%   filter_type : 'low' or 'bandpass'
%   cutoff      : scalar (e.g. 4e3) for 'low', OR [f_low, f_high] for 'bandpass'
%
% WHAT TO WRITE HERE:
% 1. Force column vector: x = x(:); N = length(x);
% 2. Take centered FFT: X = fftshift(fft(x));
% 3. Create the centered frequency axis f (column vector) from -Fs/2 to Fs/2
%    with length N (e.g., f = (-N/2 : N/2 - 1)' * (Fs / N) — handle odd N safely).
% 4. Build the binary mask H:
%    - If 'low':      H = abs(f) <= cutoff;
%    - If 'bandpass': H = (abs(f) >= cutoff(1)) & (abs(f) <= cutoff(2));
% 5. Apply mask: Y = X .* H;
% 6. Convert back to time domain and discard tiny imaginary noise:
%       y = real(ifft(ifftshift(Y)));
% =========================================================================

% TODO: implement ideal frequency-domain filtering

end
