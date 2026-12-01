# templates

LaTeX templates (article, homework, two presentations, code blocks) and plot styles for Python, MATLAB and Julia.

The compiled examples are in `previews/`. Everything else is explained in [DOCUMENTATION.md](DOCUMENTATION.md).

## Get the folder

```bash
git clone https://github.com/razrockah/templates.git ~/templates
```

## Overleaf

1. Zip the LaTeX files:

   ```bash
   cd ~/templates/latex && zip -r ~/templates_latex.zip .
   ```

2. In Overleaf: **New Project → Upload Project** and choose `templates_latex.zip`.
3. **Menu → Main document** and pick `article.tex`, `homework.tex`, `presentation.tex` or `course_presentation.tex`, then **Recompile**.

## Python

Copy the style next to your script or notebook:

```bash
cp ~/templates/plots/plotstyle.py .
```

Import it before plotting:

```python
import plotstyle
import matplotlib.pyplot as plt
```

The labels are set by LaTeX, so LaTeX must be installed.

## MATLAB

Run this before plotting:

```matlab
addpath('~/templates/plots')
plotstyle
```

Needs MATLAB R2025a or newer.

## Julia

Run this before plotting:

```julia
include(expanduser("~/templates/plots/plotstyle.jl"))
```

Needs the Plots package.
