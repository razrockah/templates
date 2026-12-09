# Documentation

LaTeX templates and plot styles that share one look: TeX Gyre Schola fonts and the BGU orange.

```
latex/
  article.tex               article or report
  homework.tex              homework assignment
  presentation.tex          16:9 Beamer presentation of research work
  course_presentation.tex   presentation for a course: course name on the title page, outline, speaker notes
  preamble.tex              packages, commands and code listings of article.tex and homework.tex
  beamer_preamble.tex       fonts, theme and commands of the two presentations
  code_blocks/              one code block per language: python, matlab, julia, openmc, serpent
  figures/                  logos of the title pages
  references.bib            the two references the templates cite
plots/
  plotstyle.py              matplotlib
  plotstyle.m               MATLAB, R2025a or newer
  plotstyle.jl              Julia, Plots.jl
previews/                   the compiled PDF of every template, an example plot of each plot style
```

## LaTeX

Copy the template with its preamble (`preamble.tex` for the article and the homework, `beamer_preamble.tex` for the presentations), `figures/` and `references.bib`. Edit the details block at the top and compile in the folder of the file:

The title page of the two presentations has the title in the middle with an orange rule under it, the author (in bold) and the unit and institute (`\talkunit`, `\talkinstitute`) under it, the subtitle or the course and the date in grey on one line, and the two logos at the bottom.

    latexmk -pdf article.tex

### Code blocks

```latex
\begin{lstlisting}[language=Julia, caption={...}, label={lst:...}]
...
\end{lstlisting}

\lstinputlisting[language=PythonPlus, firstline=1, lastline=20]{script.py}
```

| Code    | `language=`  | Inline       |
|---------|--------------|--------------|
| Python  | `PythonPlus` | `\py\|...\|`  |
| MATLAB  | `MatlabPlus` | `\ml\|...\|`  |
| Julia   | `Julia`      | `\jl\|...\|`  |
| OpenMC  | `OpenMC`     | `\omc\|...\|` |
| Serpent | `Serpent`    | `\sss\|...\|` |

- `emph={name1,name2}` colors your own names, `numbers=none` removes the line numbers.
- `\code|text|` prints text in a small gray box.
- A Unicode character that gives an error is missing from the `literate` list in `preamble.tex`.

### Commands

- Nuclides: `\nuc{238}{92}{U}` and `\iso{U}{238}` in the article and the homework, `\nuc{6}{Li}` in the presentations.
- `\todo{...}`, `\tsup{...}`, `\tsub{...}`, `\monthyear`.
- Homework: `\question[Subject]`, the `parts` environment for (a), (b), ..., and the `answer` box.
- Presentations: `\figureframe{file.pdf}` for a figure that fills the slide, `\tableframe{file.tex}{caption}` for a table from a file.
- Course presentation: write the speaker notes in `\note{...}` after a frame. Uncomment `\def\shownotes{}` to print them on the right half of each page, for `pdfpc --notes=right`.

## Plots

Figures are 160 x 90 mm, the size of a 16:9 slide, with 10 pt text.

- Python: `import plotstyle` before plotting. The copy that Python imports is `~/projects/plotstyle.py`; keep the two the same.
- MATLAB: `addpath('~/templates/plots'); plotstyle` before plotting. Save PNG files with `exportgraphics(gcf, 'name.png', 'Resolution', 300)`.
- Julia: `include(expanduser("~/templates/plots/plotstyle.jl"))` before plotting, with Plots.jl and its default GR backend. The size is right for `savefig("name.pdf")`; a PNG has 1888 x 1062 pixels, 300 dpi at the same size. The font is Computer Modern, not TeX Gyre Schola, and the colors are those of Plots.
