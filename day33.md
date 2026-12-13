# Day 33 — Data Visualization with Matplotlib

After collecting and cleaning data, the next step is seeing it. Today's lecture was about data visualization, why it matters, how to think before plotting, and then the first plot with Matplotlib.

## Why Visualize

A table of numbers hides patterns that a chart shows in a second. The lecture gave four reasons to visualize:

- EDA, exploratory data analysis: looking at the data before modelling, to spot patterns, outliers and gaps.
- Model evaluation: checking how a model is actually performing, not just trusting a single score.
- Communicate: explaining findings to other people, who will not read a thousand rows.
- Business and research: decisions and reports both land better with a clear chart than with raw numbers.

The example on the slide was a bar chart of Sales vs. Month, twelve bars rising through the year. In a table that growth is just twelve numbers. In the chart the story is visible at once: sales grow month after month, with a small dip in the middle and the strongest months at the end of the year.

## How to Plot

Before drawing anything, the lecture listed four things to keep in mind:

1. Problem first, then the type of plot or chart. The question decides the chart, not the other way round.
2. Less noise. Every extra line, colour and decoration competes with the data itself.
3. Story telling. A good chart makes one point clearly instead of showing everything at once.
4. Clarity. Labels should be readable and abbreviations explained, so nobody has to guess what an axis means.

The common chart types named were line plots, pie charts, histograms and scatter plots. Each answers a different kind of question: a line plot shows change over time, a pie chart shows parts of a whole, a histogram shows how values are spread, and a scatter plot shows how two things relate.

## Matplotlib

Matplotlib is the library for creating static, animated and interactive visualizations in Python. The usual import is:

```python
import matplotlib.pyplot as plt
```

pyplot is the part of Matplotlib that does the plotting, and plt is the short name everyone uses for it.

## The First Plot

The notebook makes the simplest possible line plot, two short lists:

```python
X = [1, 2, 3, 4]
Y = [5, 6, 7, 8]

plt.plot(X, Y)
plt.show()
```

X holds the points for the horizontal axis and Y the matching points for the vertical axis, so the plot connects (1, 5), (2, 6), (3, 7) and (4, 8) with a straight line going up. plt.plot draws the line and plt.show displays the figure. That is the whole pattern: give Matplotlib the data, tell it which kind of plot, then show it. Everything else, labels, titles, colours, other chart types, builds on these two calls.

## Verification

The notebook code was run again to check it: the import works, plt.plot draws the line through the four points (1, 5), (2, 6), (3, 7) and (4, 8), and the figure in the notebook is that same rising line. Small code, but it is the base every other chart in this series will stand on.
