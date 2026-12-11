function save_fig(fig, subfolder, filename)
% SAVE_FIG Saves a MATLAB figure as a compact 150-DPI PNG and closes it.

helper_dir = fileparts(mfilename('fullpath'));
[~, folder_name] = fileparts(helper_dir);
if strcmp(folder_name, 'helpers')
    base_dir = fileparts(helper_dir);
else
    base_dir = pwd;
end

out_dir = fullfile(base_dir, 'plots', subfolder);
if ~isfolder(out_dir)
    mkdir(out_dir);
end

out_path = fullfile(out_dir, [filename, '.png']);
theme(fig, 'light')
exportgraphics(fig, out_path, 'Resolution', 150);
close(fig);
end