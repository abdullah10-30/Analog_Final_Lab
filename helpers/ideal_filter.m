function y = ideal_filter(x, Fs, filter_type, cutoff)
    x = x(:);
    N = length(x);
    
    
    X = fftshift(fft(x));
    f = ((-floor(N/2)) : (ceil(N/2) - 1))' * (Fs / N);
    
    switch lower(filter_type)
        case 'low'
            H = abs(f) <= cutoff;
        case 'bandpass'
            H = (abs(f) >= cutoff(1)) & (abs(f) <= cutoff(2));
        otherwise
            error('ideal_filter: invalid filter_type "%s". Use "low" or "bandpass".', filter_type);
    end
    Y = X .* H;
    y = real(ifft(ifftshift(Y)));
end