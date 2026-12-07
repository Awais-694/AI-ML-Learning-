# Day 29 — HTML Basics

Today was about HTML, the language every web page is written in. The course is covering it now because the next topic is web scraping, and scraping means reading web pages, so you have to know how a page is put together first.

## What HTML Is

HTML stands for HyperText Markup Language. It is not a programming language, it is a markup language: it describes the structure of a page, what is a heading, what is a paragraph, what is a link, and the browser turns that structure into what you see on screen.

## The Basic Structure

Every HTML page follows the same boilerplate:

```html
<!DOCTYPE html>
<html>
  <head>
    <title>My First Page</title>
  </head>
  <body>
    <h1>Hello World</h1>
    <p>This is my first web page.</p>
  </body>
</html>
```

DOCTYPE tells the browser this is an HTML5 document. The html element wraps everything. The head holds information about the page, like the title that shows in the browser tab. The body holds everything that actually shows on the page.

Two small facts worth remembering: HTML is not case sensitive, so `<P>` and `<p>` both work, but lowercase is the convention everyone follows. And comments look like this and never show on the page:

```html
<!-- this is a comment -->
```

## Elements and Tags

An element is a tag plus its content, like `<p>This is a paragraph</p>`. Most tags come in a pair, an opening tag and a closing tag, but some stand alone, like `<hr>` and `<img>`.

Elements are either block or inline. Block elements, like headings, paragraphs and div, start on a new line and take up the full width available. Inline elements, like span, anchor and strong, sit inside a line and only take as much width as they need.

Semantic markup means using tags that describe what they contain, like header, footer, article, section and nav, instead of plain div elements everywhere. The page looks the same, but the structure means something, which matters for search engines and for screen readers, and later for scraping, because it tells you where things are.

## Important Tags

The tags covered today, grouped by what they do:

Headings run from h1, the biggest, down to h6. Paragraphs are p. Links are made with the anchor element, a, and images with img, which takes a src for the file and an alt text for when the image cannot load.

Lists come in two kinds: unordered lists with ul, and ordered lists with ol, and each item in either kind is an li. Tables are built from table, with tr for a row, td for a cell and th for a header cell. The colspan and rowspan attributes let one cell stretch across several columns or rows.

Div is a block-level container for grouping things, span is its inline version. Hr draws a horizontal line across the page. Sup and sub raise or lower text, for things like x squared or the 2 in H2O. Button makes a clickable button.

Forms are how a page collects input. A form element wraps input elements, and each input has a type: text for plain text, checkbox for ticking boxes, radio for picking one option out of a group, range for a slider, and select for a dropdown list, with textarea for longer multi-line text. Placeholders show a hint inside an empty field, labels describe what a field is for, and the name attribute is what gets sent when the form is submitted, so two fields with the same name belong together.

HTML entities are how you write characters that HTML would otherwise read as code, like &amp; for &, &lt; for <, and &copy; for the copyright sign.

## Attributes

An attribute gives extra information about an element, written inside the opening tag:

```html
<a href="https://example.com">Visit the site</a>
```

Here href is the attribute and the link is its value. Attributes are the reason the tag knows what to do: without src an image has nothing to show, and without href an anchor has nowhere to go.

## Emmets

Emmet is a shorthand for writing HTML fast. Instead of typing every tag by hand, you write a short expression and it expands into the full markup, for example a div with a list inside it. It is a typing shortcut, not a different language, and it is useful once you know the tags it is expanding.

## Why This Matters for Data Collection

All of this connects back to the data collection lesson. Web scraping reads a page's HTML and pulls out the pieces you want, so knowing tags, attributes and the difference between a div and a semantic element is what lets you point at the right part of a page. The next step is starting with web scraping itself.
