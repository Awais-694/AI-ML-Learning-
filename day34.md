# Day 34 — Plot Methods, Multiple Datasets and Format Strings

Yesterday was the first plain line plot. Today it got real data and real labels: Oscar-winning movies and their revenue, then the same years for non-Oscar movies on the same plot, so the two can be compared at a glance.

## Important Plot Methods

A bare line is not a finished chart. Three methods turn it into one:

- plt.title() puts a heading on the plot.
- plt.xlabel() labels the horizontal axis.
- plt.ylabel() labels the vertical axis.

The notebook plots Oscar movie revenue across five years:

```python
oscar_movies = [
    "The Dark Knight",
    "The Hurt Locker",
    "The King's Speech",
    "The Artist",
    "Argo"
]

years = [2008, 2009, 2010, 2011, 2012]
oscar_revenue = [1005, 170, 427, 133, 232]

plt.plot(years, oscar_revenue)

plt.title("Oscar Movies Revenue in each Year")
plt.xlabel("Years")
plt.ylabel("Revenue (in $M)")
```

The Dark Knight in 2008 made 1005 million, then revenue falls hard, The Hurt Locker at 170, a small recovery with The King's Speech at 427, and back down again. With the title and axis labels in place, anyone can read that story off the chart without knowing the data behind it. That is the clarity point from yesterday, applied.

## Multiple Datasets on One Line Plot

One plot can hold more than one line. Calling plt.plot again draws a second line on the same axes, and the label argument on each call names the line so plt.legend() can show which is which:

```python
non_oscar_movies = ["Slumdog Millionaire", "Avatar", "Inception", "Hugo", "Lincoln"]
non_oscar_revenue = [378, 2788, 829, 185, 275]

plt.plot(years, oscar_revenue, label="Oscar Movies")
plt.plot(years, non_oscar_revenue, label="Non-Oscar Movies")

plt.title("Oscar Movies vs Non-Oscar Movies Revenue")
plt.xlabel("Year")
plt.ylabel("Revenue (in $M)")
plt.legend()
```

Now the comparison is immediate. In 2009 Avatar made 2788 million while the Oscar winner that year made 170. Winning the award and winning at the box office are clearly two different things, and the chart says it faster than any table could. The legend is what makes two lines readable instead of confusing, so label and legend always go together.

## Format Strings

The lecture then styled the Oscar line so it stands out from the other one:

```python
plt.plot(years, oscar_revenue, color="red", marker="<", linestyle="-.", linewidth=5, label="Oscar Movies")
```

Each argument changes one thing: color sets the line colour, marker puts a symbol on every data point, linestyle changes the line pattern, "-." is dash-dot, and linewidth controls how thick the line is. Together they are the format options for a line, the difference between a plot that works and a plot that communicates. A thick red dash-dot line for Oscar movies against the plain blue line for the rest is impossible to mix up.

## Verification

The notebook code was run again to check it. The first plot draws the Oscar revenue line with its title and axis labels, the second plot holds both lines with a legend reading Oscar Movies and Non-Oscar Movies, and the data matches the lists in the notebook. One small note: the saved notebook still has the plain version of the second plot, without the red styling. The styled line with color, marker, linestyle and linewidth is from the lecture screenshot, and running it confirms the arguments work as shown, a red dash-dot line with triangle markers. Adding that one line to the notebook is all it takes to match the lecture.
