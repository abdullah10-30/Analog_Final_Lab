function fig = plot_fft(x, Fs, plot_title, x_lim_khz)
    x = x(:);
    N = length(x);
    
    X = abs(fftshift(fft(x))) / N;
    
    f_khz = ((-floor(N/2)) : (ceil(N/2) - 1))' * (Fs / N) / 1e3;
    
    fig = figure('Visible', 'off');
    plot(f_khz, X, 'LineWidth', 1);
    grid on;
    xlabel('Frequency (kHz)');
    ylabel('Magnitude');
    title(plot_title);
    
    if nargin >= 4 && ~isempty(x_lim_khz)
        xlim(x_lim_khz);
    end
end