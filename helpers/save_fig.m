function save_fig(fig, subfolder, filename)

    out_dir = fullfile('plots', subfolder);
    if ~exist(out_dir, 'dir')
        mkdir(out_dir);
    end

    out_path = fullfile(out_dir, [filename, '.png']);
    exportgraphics(fig, out_path, 'Resolution', 150);
    close(fig);
end