function save_fig(fig, subfolder, filename)
% =========================================================================
% Lightweight Figure Saver (MATLAB Online Friendly)
% =========================================================================
% INPUTS:
%   fig       : figure handle to save
%   subfolder : 'exp1', 'exp2', or 'exp3'
%   filename  : output name without extension (e.g. 'dsb_sc_spectrum')
%
% WHAT TO WRITE HERE:
% 1. Build output path: out_dir = fullfile('plots', subfolder);
%    Create folder if it doesn't exist: if ~exist(out_dir, 'dir'), mkdir(out_dir); end
% 2. Save as a compact 150-DPI PNG (NEVER save .fig files — they get huge
%    at 500 kHz and freeze MATLAB Online):
%       exportgraphics(fig, fullfile(out_dir, [filename '.png']), 'Resolution', 150);
% 3. Close the figure immediately to free browser/session RAM:
%       close(fig);
% =========================================================================

% TODO: implement PNG export and figure close

end
