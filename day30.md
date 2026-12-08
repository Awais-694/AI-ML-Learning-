# Day 30 — Web Scraping with Requests and BeautifulSoup

Today was about web scraping, which is getting data from a web page itself instead of from an API. It follows straight on from the HTML lesson, because scraping means reading a page's HTML and pulling out the pieces you want. The practice site used today is Scrape This Site, a sandbox made for learning scraping.

## A Basic GET Request

A GET request is used to retrieve a web page or an API response. The requests library sends it, and the response object holds everything that comes back:

```python
import requests

URL = "https://example.com"
res = requests.get(URL)

print(res.status_code)  # HTTP status (200 = OK)
print(res.text)         # HTML content of the page as a string
print(res.content)      # Raw bytes of the response
print(res.headers)      # Metadata like content type, server info etc.
```

status_code is the number that says whether the request worked. text is the page as a string, which is what you usually work with. content is the same thing as raw bytes, useful when the response is not text, like an image. headers is a dictionary of metadata the server sends back, like the content type and the date.

## Common Status Codes

The lecture listed the status codes you run into most often:

| Code | Meaning |
|------|---------|
| 200 | OK |
| 301/302 | Redirect |

200 means the request worked and the page came back fine. 301 and 302 mean the page has moved, and the browser or requests follows the redirect to the new address.

## Handling Errors

A request can fail, so the lecture showed how to guard against that:

```python
import requests

try:
    r = requests.get("https://example.com", timeout=5)
    r.raise_for_status()  # Raises error for 4xx/5xx responses
except requests.exceptions.RequestException as e:
    print("Error:", e)
```

timeout=5 means give up if the server does not answer within 5 seconds, instead of waiting forever. raise_for_status raises an error when the status code is a 4xx or 5xx, so a missing page or a server error does not pass silently. The try and except around it catches any request problem, like a connection failure or a timeout, and prints the error instead of crashing.

## Headers and Being Polite

Websites often expect certain headers, like User-Agent, which tells them the request is coming from a real browser. Sending one can help avoid getting blocked when sending automated requests:

```python
headers = {
    "User-Agent": "Mozilla/5.0"
}

response = requests.get("https://example.com", headers=headers)
print(response.text)
```

Delays help too. time.sleep() can be used between requests to avoid hitting the server too fast, which is the polite way to scrape and also keeps you from getting blocked.

## Saving a Page to a File

The notebook put this into practice on the Scrape This Site simple page, which lists information about all the countries in the world:

```python
URL = "https://www.scrapethissite.com/pages/simple/"
res = requests.get(URL)
```

```text
<Response [200]>
```

The status code is 200, so the page came back fine. Then the headers were printed and the whole page was saved to a file, so it can be worked on without requesting it again:

```python
if res.status_code == 200:
    print(res.headers)
    with open("scraped_data/data1.html", "w", encoding="utf-8") as f:
        f.write(res.text)
```

The headers show the page came back as text/html, served through Cloudflare, with the date and time of the response. The saved file, scraped_data/data1.html, holds the full HTML of the page.

## Reading the Page with BeautifulSoup

Saving the HTML is only half the job. BeautifulSoup is the library that parses the HTML and lets you search through it. It needs a parser, and the lecture used lxml:

```python
!pip install lxml
```

```python
from bs4 import BeautifulSoup
with open("scraped_data/data1.html", "r") as f:
    html_content = f.read()
    soup = BeautifulSoup(html_content, "lxml")
```

One thing worth noting: the first install attempt in the notebook used `!{sys.executable} -m pip install lxml` and failed, because the Python path on this machine contains a space (`D:\AiMl data packages installation`) and the shell split it at the space. The plain `!pip install lxml` worked, and lxml 6.2.1 was already installed.

Showing the soup object prints the whole parsed page, starting with:

```html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8"/>
<title>Countries of the World: A Simple Example | Scrape This Site | A public sandbox for learning web scraping</title>
```

So soup now holds the full page as a parsed structure, ready to be searched. The actual extraction of the country names and details from it is the next step.

## Verification

The same code was run again to check the notebook: the Scrape This Site page still returns status 200, the saved page has the same title, and parsing it with BeautifulSoup finds 250 country blocks, the first one being Andorra with capital Andorra la Vella. The error-handling snippet against example.com also returns 200, with and without the User-Agent header. So the page is live and the notebook outputs match what the code actually produces.
