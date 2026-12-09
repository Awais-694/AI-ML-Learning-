# Day 31 — BeautifulSoup Methods and Storing Collected Data

Yesterday the page was saved and parsed into a soup object. Today was about actually pulling things out of that soup and saving the result as a file. The page is the same one, the Scrape This Site simple page with all the countries in the world.

## The DOM

The lecture started with the DOM, the Document Object Model. It is the idea that a web page is a tree of nested tags: every tag sits inside a parent tag, can have children inside it, and can have siblings next to it. BeautifulSoup turns the HTML into that tree, and then you move around in it to find what you want.

## Finding Things

BeautifulSoup has a set of methods for searching the tree:

```python
soup.find("h3")          # first match only
soup.find_all("h3")      # every match
tag.find_parent("div")   # the tag above it
tag.find_next("div")     # the next tag after it
tag.find_previous("div") # the tag before it
```

find returns the first matching tag, find_all returns all of them as a ResultSet, which works like a list. find_parent climbs up the tree, find_next and find_previous move sideways through the page in document order. The commented-out line in the notebook shows find_parent in use: the parent div of a country name has the classes col-md-4 and country.

## Navigating the Tree

Besides searching, you can walk the tree directly:

- parent: the tag one level above
- children: the tags directly inside a tag
- descendants: all the tags nested inside it, at any depth
- next_sibling(): the next tag at the same level
- previous_sibling(): the previous tag at the same level

Searching finds things by name or attribute anywhere in the page, navigating moves step by step from a tag you already have. Both end up at the same places, navigating is just shorter when you are already standing next to what you want.

## Pulling Out the Countries

The notebook put the methods to work on the saved page. Every country name on the page sits in an h3 tag, so find_all grabs all 250 of them at once:

```python
all_h3 = soup.find_all("h3")
```

Then for each heading, the name comes from the heading itself and the population from the div right after it:

```python
for h3 in all_h3:
    name = h3.get_text(strip=True)
    population = h3.find_next("div").select("span.country-population")[0].get_text(strip=True)
```

h3.attrs shows what attributes the tag carries, and for every country heading it is the same:

```text
{'class': ['country-name']}
```

So the name is in the h3, the population is in a span with the class country-population inside the next div, and the loop prints all 250 populations, starting with 84000 for Andorra.

## Storing the Collected Data

Printing is not storing, so the second half of the lesson turns the loop into a list and saves it. Each pair goes into a list, the list becomes a DataFrame, and the DataFrame is written to a CSV file:

```python
all_countries = []
for h3 in all_h3:
    name = h3.get_text(strip=True)
    population = h3.find_next("div").select("span.country-population")[0].get_text(strip=True)
    all_countries.append([name, population])
```

```python
import pandas as pd
df = pd.DataFrame(all_countries, columns=["Name", "Population"])
df.to_csv("cleaned_data/data.csv", index=False)
```

index=False matters: without it, pandas would add its own index as an extra first column in the file. The saved file, data.csv, has a header row plus 250 rows, one per country. The first row is Andorra, 84000, and the last is Zimbabwe, 11651858.

One small thing worth fixing next time: four names came out garbled in the CSV, like Åland showing up as Ã…land, and the same for Saint Barthélemy, Réunion and São Tomé and Príncipe. That happened because the notebook opened data1.html without encoding="utf-8", so Windows read it with its default encoding instead. Opening the file with encoding="utf-8" gives the correct names. The uploaded data.csv is his file exactly as it was saved, garbled names included.

## Verification

The same code was run again to check the notebook: the page still returns status 200, find_all finds 250 h3 tags, the loop collects 250 name and population pairs, and the CSV built from them matches his file row for row, first Andorra 84000 and last Zimbabwe 11651858, with only those four encoding rows differing. So the extraction works and the saved file holds what the page actually lists.
