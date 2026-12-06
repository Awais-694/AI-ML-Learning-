# Day 28 — Working with APIs using Requests

Today was about getting data from the internet instead of from a file. An API is an Application Programming Interface, a way for one program to ask another program for data. The lecture used Amazon as the example: instead of opening the website and copying products, prices and reviews by hand, the site's API gives you the same data in a structured form when you ask for it. That is one of the data collection techniques from the earlier lesson, alongside public datasets, databases and web scraping.

## The Requests Library

The requests library is how Python talks to an API. First it is installed, then imported:

```python
!pip install requests
import requests
```

The lecture used a free practice API, the Stephen King API, which lists his books. The endpoint for all the books is:

```python
URL = "https://stephen-king-api.onrender.com/api/books"
res = requests.get(URL)
```

requests.get sends a GET request to that URL and returns a response object. Showing it gives:

```python
res
```

```text
<Response [200]>
```

The 200 is the status code, and it means the request worked. Anything else, like 404, would mean something went wrong.

## From Response to a Table

The response holds the data as JSON, so the next step is to read it into Python:

```python
json_data = res.json()
```

The JSON has one key, data, which holds a list of one dictionary per book. pd.json_normalize flattens that list into a DataFrame, and then only the four columns needed are kept:

```python
import pandas as pd
df = pd.json_normalize(json_data['data'])
df = df[['id', 'Title', 'Year', 'ISBN']]

df
```

The result is a table of 68 books:

|    | id | Title | Year | ISBN |
|----|----|-------|------|------|
| 0  | 1  | Carrie | 1974 | 978-0-385-08695-0 |
| 1  | 2  | Salem's Lot | 1975 | 978-0-385-00751-1 |
| 2  | 3  | The Shining | 1977 | 978-0-385-12167-5 |
| 3  | 4  | Rage | 1977 | 978-0-451-07645-8 |
| 4  | 5  | The Stand | 1978 | 978-0-385-12168-2 |
| ... | ... | ... | ... | ... |
| 63 | 73 | Gwendy's Final Task | 2022 | 978-1-58767-801-1 |
| 64 | 74 | Fairy Tale | 2022 | 978-1-6680-0217-9 |
| 65 | 75 | Holly | 2023 | 978-1-6680-1613-8 |
| 66 | 76 | Never Flinch | 2025 | 978-1-6680-8933-0 |
| 67 | 77 | Other Worlds Than These | 2026 | 978-1-66823-309-2 |

The first book in the list is Carrie from 1974 and the last one is Other Worlds Than These from 2026. The ids run from 1 to 77 but there are only 68 rows, so a few ids in between are missing from the API itself.

## What Else the API Offers

The Stephen King API page shows more endpoints than the one used today. Besides GET /api/books there is GET /api/books/{id} for a single book, GET /api/shorts and GET /api/shorts/{id} for his short stories, and GET /api/villains and GET /api/villain/{id} for the villains. The {id} part is a placeholder for the number of the item you want. None of these were called in the notebook, they are just what the API makes available.

## Verification

The same code was run again to check the notebook: the request still returns status 200, the JSON still has the data key, and the table still comes out as 68 rows with the same first and last books. So the API is live and the output in the notebook matches what the code actually produces.
