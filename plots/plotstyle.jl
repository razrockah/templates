# Shared Plots.jl style, the sizes of plotstyle.py: include("plotstyle.jl") before plotting.
using Plots

default(size = (160, 90) ./ 25.4 .* 72,   # 160 x 90 mm as PDF, a 16:9 beamer slide
        dpi = 300 * 100 / 72,             # PNG: 300 dpi at that size
        fontfamily = "Computer Modern",
        tickfontsize = 7,                 # Plots prints text 1.5 times larger: 7 is 10 pt, 8 is 12 pt
        legendfontsize = 7,
        guidefontsize = 8,
        titlefontsize = 8,
        linewidth = 1.5,
        framestyle = :box)
