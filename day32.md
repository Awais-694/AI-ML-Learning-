# Day 32 — Quotes Activity: Extracting Life-Tagged Quotes from All Pages

The activity was simple to state and took two steps to finish: from the Quotes site, extract all quotes and their authors from all pages, but only the ones with the life tag. The site is quotes.toscrape.com, a practice site made for scraping, with 100 quotes spread over 10 pages. The first step downloads every page, the second step reads the saved pages and picks out the life quotes.

## Step 1: Downloading All the Pages

The pages are numbered, page 1 to page 10, and there is no list anywhere that says how many there are, so the notebook finds out by itself. It starts at page 1 and keeps going until a page comes back with no quotes on it:

```python
page_count = 1

while True:
    URL = f"https://quotes.toscrape.com/page/{page_count}/"
    res = requests.get(URL)

    soup = BeautifulSoup(res.text, "lxml")
    quotes = soup.select("div.quote")

    if not quotes:
        print("no valid pages anymore..")
        break
    with open(f"scraped_data/quotes{page_count}.html", "w", encoding="utf-8") as f:
        f.write(res.text)
        print(f"Downloaded data from page{page_count}")

        page_count = page_count + 1
```

The loop is a while True with a break inside, which is the usual shape when you do not know in advance how many rounds there will be. Each round builds the URL with an f-string, fetches the page, and parses it with BeautifulSoup and the lxml parser. soup.select("div.quote") grabs every quote block on the page. If that list is empty, the page is not a real page anymore, so it prints the message and breaks. Otherwise the raw HTML is saved to scraped_data/quotesN.html, opened with encoding="utf-8" so the curly quotes and accented names save correctly, and the counter moves on.

The output tells the whole story:

```text
Downloaded data from page1
Downloaded data from page2
...
Downloaded data from page10
no valid pages anymore..
```

Ten pages exist. Page 11 has no quote blocks, so the loop stops there by itself. Saving the pages first and parsing them later is the same habit as the last two days: the download happens once, and then the parsing can be re-run as many times as needed without hitting the site again.

## Step 2: Picking Out the Life Quotes

With the pages saved, the second part opens one of them and works on the soup:

```python
with open("scraped_data/quotes1.html", "r", encoding="utf-8") as f:
    html_content = f.read()
    soup = BeautifulSoup(html_content, "lxml")
```

Then it looks at every quote block and checks its tags:

```python
all_quotes = soup.select("div.quote")
life_quotes = []

for q in all_quotes:
    all_tags = []

    for tag in q.select(".tags .tag"):
        all_tags.append(tag.get_text())

    if "life" in all_tags:
        text = q.select_one("span.text").get_text()
        author = q.select_one("small.author").get_text()

        life_quotes.append([text, author])
        print(life_quotes)
```

Each quote block on the page is a div with the class quote. Inside it, the tags sit under .tags .tag, so q.select(".tags .tag") collects them all and get_text pulls out each tag name. If "life" is among them, the quote counts: span.text holds the quote itself and small.author holds who said it. select_one is used here instead of select because there is only one text and one author per quote, and it returns the tag directly instead of a list. Each matching pair goes into life_quotes as [text, author], and the list is printed as it grows, so you can watch it fill up.

On page 1 alone this finds 2 quotes, the Albert Einstein one about living life as though everything is a miracle, and the André Gide one about being hated for what you are.

## The Saved File

Running the same filter over all ten saved pages gives 13 quotes with the life tag, and those are the ones saved in life_quotes.csv, with a header row of quote,author. The first row is Albert Einstein, "There are only two ways to live your life. One is as though nothing is a miracle. The other is as though everything is a miracle.", and the last is Mark Twain, "The fear of death follows from the fear of life. A man who lives fully is prepared to die at any time." Einstein appears twice in the file, and so does Mark Twain.

## Verification

The code was run again to check the notebook. The download loop fetches pages 1 to 10 and stops at page 11 with "no valid pages anymore..", exactly as the notebook shows. The filter run over all ten saved pages finds 13 life quotes, and the saved CSV holds those same 13 quote and author pairs, first Einstein and last Mark Twain. Two small things worth noting: the saved notebook's second part reads only quotes1.html, which on its own gives just the 2 quotes from page 1, so the full 13 in the CSV come from running that same filter over each saved page; and the order in the CSV is not page order, the Jimi Hendrix and Khaled Hosseini quotes sit 3rd and 4th in the file while page order puts them last. The data itself is complete, all 13 quotes are there.
