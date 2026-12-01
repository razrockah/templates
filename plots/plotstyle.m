% Shared MATLAB plot style, the sizes and fonts of plotstyle.py: run plotstyle before plotting.

% figure: 160 x 90 mm, a 16:9 beamer slide, in the light theme
set(groot, 'defaultFigureUnits', 'inches');
set(groot, 'defaultFigurePosition', [1 1 160/25.4 90/25.4]);
s = settings;
s.matlab.appearance.figure.GraphicsTheme.TemporaryValue = 'light';

% fonts: 10 pt, axis labels and title 12 pt
set(groot, 'defaultAxesFontName', 'TeX Gyre Schola');
set(groot, 'defaultTextFontName', 'TeX Gyre Schola');
set(groot, 'defaultAxesFontSize', 10);
set(groot, 'defaultAxesLabelFontSizeMultiplier', 1.2);
set(groot, 'defaultAxesTitleFontSizeMultiplier', 1.2);
set(groot, 'defaultAxesTitleFontWeight', 'normal');

% lines and axes as in matplotlib
set(groot, 'defaultLineLineWidth', 1.5);
set(groot, 'defaultAxesBox', 'on');
set(groot, 'defaultAxesLayer', 'bottom');
