"""Shared matplotlib style: import plotstyle (before plotting) to apply it."""
from matplotlib import rcParams

rcParams.update({'figure.figsize': (160 / 25.4, 90 / 25.4),   # 160 x 90 mm, a 16:9 beamer slide
                 'figure.constrained_layout.use': True,
                 'savefig.dpi': 300,
                 'axes.labelsize': 'large',
                 'axes.titlesize': 'large',
                 'axes.axisbelow': True,
                 'font.family': 'serif',
                 'pdf.use14corefonts': True,
                 'font.size': 10.0,
                 'text.usetex': True,
                 'text.latex.preamble': r'\usepackage{amsmath}'
                                        r'\usepackage[T1]{fontenc}'
                                        r'\usepackage{tgbonum}'
                                        r'\usepackage{tgschola}'
                                        r'\usepackage[italic]{mathastext}'})
