function y = add_awgn(x, snr_dB)
    % Measure average signal power
    sig_power = mean(abs(x(:)).^2);
    
    % Convert SNR from dB to linear scale and compute required noise power
    snr_linear  = 10^(snr_dB / 10);
    noise_power = sig_power / snr_linear;
    
    % Generate real (or complex) white Gaussian noise with matching variance
    if isreal(x)
        noise = sqrt(noise_power) * randn(size(x));
    else
        noise = sqrt(noise_power / 2) * (randn(size(x)) + 1i * randn(size(x)));
    end
    
    y = x + noise;
end