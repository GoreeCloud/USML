# USML 0.4 specification

Internal document revision: rev.4. External document version: 0.4.0. Last edited: 2026-12-23T03:05:37+00:00.

**Status: draft, implemented by `usml` 0.4.0-dev.1.** Where this document and the implementation differ, that is a bug in one of them.

## 1. Files

A USML file is UTF-8 text with the extension `.usml`. The first line that is not blank or a comment is `usml 0.4`. Files that say `usml 0.1`, `usml 0.2` or `usml 0.3` still work, but can't use what came later. Version 0.2 added `data`, `each` and text made of parts. Version 0.3 added `select`, `checkbox`, `slider`, `destination`, and the properties `range`, `current`, `count`, `secret`, `font`, `scroll`, `names-row`, `sort` and `announce`. Version 0.4 added `picture`, `group`, `fold`, `file`, `flow: board`, and the properties `rows`, `open`, `strike`, `material` and `appearance`. Comments run from `//` to the end of the line.

After that come any number of `theme`, `data`, `picture`, `style`, `component` and `page` blocks, in any order. There must be at least one page.

```text
file       = "usml" number { theme | data | picture | style | component | page }
theme      = "theme" "{" { name ":" value [ "|" value ] } "}"
data       = "data" name "(" { name ":" type [ "=" value ] } ")" "{" { row } "}"
row        = value { value }                         (one row on each line)
picture    = "picture" name number number "{" { value [ "|" value ] text } "}"   (one shape on each line)
style      = "style" name "{" { property | when } "}"
component  = "component" Name [ "(" { name ":" type [ "=" value ] } ")" ] block
page       = "page" [ text ] block
element    = name { style-name } [ text ] [ block ]
use        = Name [ "(" { name ":" value } ")" ] [ block ]
block      = "{" { property | element | text | use | when | each | "slot" } "}"
each       = "each" name "in" name [ "when" test { "and" test } ] block [ "else" block ]
property   = name ":" value { value }
when       = "when" test { "and" test } block [ "else" ( block | when ) ]
test       = [ "not" ] path [ ( "<" | "<=" | ">" | ">=" | "==" | "!=" ) value ]
value      = number | number "u" | number "%" | name | color | text | "{" path "}"
path       = name [ "." name ]
```

Items end at the end of a line, or at `;`. Names use letters, digits, `_` and `-`. A name that starts with a capital letter is a component.

## 2. Values

| Written | Means |
| --- | --- |
| `16` | 16 points. A point is the same apparent size on every screen density |
| `4u` | 4 steps of the GC UI spacing scale, 16 points. The steps are 0 1 2 3 4 5 6 8 10 12 16. Others get a warning |
| `50%` | A share of the room the parent offers |
| `accent` | A name. What it can be depends on the property |
| `#166b4b` | A color with 3, 6 or 8 digits. The last two of 8 are how solid it is |
| `"text"` | Text on one line. `\n` `\"` `\\` `\{` and `\}` stand for a new line, a quote, a backslash and braces |
| `{name}` `{row.name}` | A component's parameter or a value from a row, in a value or inside text. A bare name is never a parameter |

There are no other units.

## 3. Which value applies

This is the whole rule: **properties are read in order, and the last one with a name wins.**

1. The element's defaults from GC UI
2. The styles named after the element, in the order they are named
3. The element's own block, top to bottom, including the parts of `when` that hold

There are no selectors, no specificity and no `important`. Only two things pass from a parent to what is inside it: the text color and the background it is read against.

## 4. Elements

Each element says what something **is**. `flow` and the other properties say how it looks, so changing the look never changes the meaning.

| Elements | Meaning |
| --- | --- |
| `page` | A whole page. Its text is the title |
| `main` `nav` `header` `footer` `aside` | Landmarks that people can jump between |
| `section` | A part of a page. It is a landmark if it has a `label` |
| `form` `list` `item` | A form, a list and one entry in it. An item goes straight inside its list |
| `table` `head` `line` `cell` | A table, its headings, a row and a cell. The table's text is its name, for assistive technology |
| `column` `row` `stack` `grid` | Arrangement only, with no meaning of its own |
| `group` | A titled part of a form. The title is shown and read out |
| `fold` | A title that opens and closes what is under it. What is closed takes no room and is not read out |
| `heading` `text` `link` `badge` | Words. A heading has a `level` from 1 to 6 |
| `strong` | Important words, inside `text` |
| `button` `field` `toggle` `checkbox` | Things to press, fill in, switch on and tick |
| `file` | Choosing a file. It shows the name of the file, or its `hint` |
| `choice` `select` `slider` | One of a few options that are all in view, one of a list that opens, and an amount in a range |
| `destination` | A place in the app, inside `nav`. It can have an icon and a `count` |
| `meter` `image` `icon` | An amount from 0 to 100, a picture and a small sign |
| `divider` `space` | A line, and room that takes up what is left |

An icon is decorative unless it has a `label`. An image shows a `picture` from the same file; see section 9. When there is none by that name, a panel with the description takes its place.

## 5. Properties

| Property | Works on | What it does |
| --- | --- | --- |
| `width` | every element | Fill, hug, points or % |
| `height` | every element | Fill, hug, points or %. fill always works |
| `min-width` | every element | Never narrower than this |
| `max-width` | every element | Never wider than this |
| `min-height` | every element | Never shorter than this |
| `max-height` | every element | Never taller than this |
| `pad` | every element | Space inside: all, or vertical horizontal, or top right bottom left |
| `gap` | elements that hold others | Space between the parts |
| `flow` | elements that hold others, `destination` | Column, row, stack, grid or board, which packs parts of uneven height into columns. On a destination, column puts the icon above its name |
| `align` | every element | Where the content sits: start center end, top middle bottom, or spread |
| `place` | every element | Where this element sits inside its parent |
| `wrap` | elements that hold others | A row goes on to a new line when it is full |
| `columns` | elements that hold others | A number, or `fit 240` for as many as there is room for |
| `span` | every element | How many grid columns to take |
| `fill` | every element | Background color. Text on it gets the matching ink by itself |
| `color` | every element | Text and icon color |
| `stroke` | every element | Outline: a width and a color |
| `radius` | every element | Corner rounding: sm md lg xl full, or points |
| `material` | elements that hold others | Surface or lens. Lens is frosted glass, for what floats above the content |
| `appearance` | elements that hold others | Dark or light, whatever the rest of the page is |
| `shadow` | every element | 0 to 4, from GC UI elevation |
| `size` | `heading`, `text`, `link`, `badge`, `button`, `icon`, `words` | Display title section heading body support label overline, or points |
| `weight` | `heading`, `text`, `link`, `words`, `button` | Regular or semibold |
| `lines` | `heading`, `text`, `link` | Most lines to show before shortening with … |
| `level` | `heading` | 1 to 6, its place in the outline |
| `label` | every element | The name that assistive technology reads |
| `decorative` | `image`, `icon`, `text` | Says nothing, so assistive technology skips it |
| `alt` | `image` | What the picture shows |
| `action` | `button`, `toggle`, `field`, `choice`, `form`, `item`, `select`, `checkbox`, `slider`, `cell`, `file`, `fold` | The name of what the host app should do |
| `to` | `link`, `item`, `destination` | Where a link leads |
| `look` | `button` | Primary, secondary, quiet or danger |
| `icon` | `button`, `badge`, `text`, `destination`, `field`, `file` | A GC UI icon shown with the text |
| `name` | `icon` | A GC UI icon |
| `value` | `field`, `meter`, `choice`, `select`, `slider`, `file` | Text in a field, the name of a file, 0 to 100 on a meter, or the option that is chosen |
| `range` | `slider` | The lowest and highest value |
| `current` | `destination`, `item` | The place people are in, or the entry they are looking at |
| `count` | `destination` | A number shown beside the name, such as how many are waiting |
| `secret` | `field` | Shows dots in place of what is written, everywhere |
| `font` | `text`, `words`, `field` | Ui, or mono for codes and commands |
| `scroll` | elements that hold others | Content that is taller than this element scrolls inside it |
| `names-row` | `cell` | This cell says what its row is about |
| `sort` | `cell` | For headings: up, down, or yes for a column that can be sorted |
| `rows` | `field` | How many lines of writing it has room for |
| `open` | `fold`, `button` | Whether what is inside shows, or what a button opens |
| `strike` | `text`, `checkbox` | A line through the words, for what is done or no longer true |
| `announce` | every element | Read out by assistive technology when it changes |
| `options` | `choice`, `select` | What can be chosen, in order |
| `hint` | `field`, `file` | Example shown while a field is empty |
| `on` | `toggle`, `checkbox`, `button` | Whether it starts switched on, or a button that stays pressed |
| `disabled` | `button`, `field`, `toggle`, `choice`, `select`, `checkbox`, `slider`, `destination`, `item`, `file` | Visible, but can't be used |
| `tone` | `badge`, `meter` | Neutral accent positive warning negative |
| `source` | `image` | The name of a `picture` in this file |
| `lang` | `page`, `text`, `section` | Language, such as en or es-MX |
| `id` | every element | A name that tests and host apps can rely on |

## 6. Layout

**Width goes from the outside in.** In a column, stack or grid, most elements take the full width. Buttons, badges, icons, links and images take what they need. In a row, everything takes what it needs, except fields, meters and `space`, which fill. `width` changes that.

In a row, fixed parts and parts that hug their content are placed first. Parts that `fill` share the rest evenly, but none goes below its longest word. If there is too little room, the parts that hug give way, each in proportion to how far it can still shrink.

**Height goes from the inside out.** An element is as tall as its content unless told otherwise. `height: fill` takes what is left:

- in a page, down to the bottom of the window
- in a column, what the other parts leave over, shared evenly
- in a row, the height of the tallest part

This works at any depth. The parents need no height of their own if they also fill.

**`align` uses the screen's axes.** `start center end` go across, and `top middle bottom` go down, whatever the flow is. `spread` puts the extra room between the parts. Rows place their parts in the middle by default, and everything else starts at the top. `place` does the same for one element inside its parent.

**A grid** has a fixed number of `columns`, or `columns: fit 240` for as many columns of at least 240 points as there is room for. Cells in one line are equally tall.

**A board** (`flow: board`, with `columns` as in a grid) is for parts of uneven height. Each part goes into the column that is shortest so far. They are still read in the order they are written.

**A divider** between parts that stand side by side goes from top to bottom. Elsewhere it goes across.

**A button** shows its label on one line. If its `width` is set, a long label goes on to more lines. A button that is pressed in, with `on: yes`, has a filled icon, so color is not the only sign.

**A table** gives each column the width of what is in it. If the narrowest columns still do not fit, each row turns into labelled lines, with the headings as labels. Nothing is cut off and nothing scrolls sideways.

**On a narrow screen, a table can say more.** The cell with `names-row: yes` goes on top of its labelled lines, and the other values line up at the end. Headings with `sort` stay above the table, because people press them. A table also turns into labelled lines when its columns would fit only by breaking most cells over several lines.

**A part with `scroll: yes`** shows what fits and scrolls the rest. It needs a limit on its height: `height: fill` or points. Nothing inside it is painted outside it, and one inside another is held by both.

**A choice** puts its options side by side when they fit, and under each other when they do not.

**Lines of text** end sensibly. A heading of several lines gets lines of about the same length. Other text avoids leaving one word on its last line. Neither ever adds a line. `\n` in a text turns this off. A long word can break after a `-` or `/` that has a letter on both sides.

**There are no margins.** Space belongs to the parent: `gap` between parts, and `pad` around them.

## 7. Conditions

`when` can test:

- `width`: the room the parent offers this element. It never depends on what the element does with it, so a condition can't contradict itself
- `page-width`: the width of the page
- `dark` and `light`
- a component's parameter

`compact`, `medium` and `expanded` are the GC UI breakpoints 600, 900 and 1200.

## 8. Theme

`accent` is `neutral`, `iris`, `lagoon`, `ember` or `moss`, or any color. Every other entry in `theme` adds a color with a value for light and one for dark: `hero: #0b3b45 | #0e2f37`.

`fill` with a GC UI color also sets the ink that belongs on it. With any other solid color, USML picks an ink with a contrast of at least 4.5. A later `color` replaces it.

**Materials** follow GC UI's three layers. The page is Canvas. `material: surface` is a solid part that floats, with a thin edge and a small shadow. `material: lens` is frosted glass: what is behind it shows through, blurred, under a veil of GC UI's lens color. It is for navigation and for actions that stay in reach, not for things to read. Its text is checked against the solid color GC UI gives for it. In SVG files, glass is drawn in that solid color.

`appearance: dark` or `light` gives one part of a page its own colors, whatever the rest of the page is. It brings its own fill and ink.

## 9. Pictures

```text
picture star 24 24 {
  accent "M12 2.6L14.9 8.9L21.8 9.7L16.7 14.4L18.1 21.2L12 17.8L5.9 21.2L7.3 14.4L2.2 9.7L9.1 8.9Z"
}

image "" { source: "star"; alt: "Favorite"; width: 16 }
```

A picture has a name, a width and a height, and one shape on each line. A shape has a color, or one for light and one for dark, and then its outline. The color can be written with `#`, or be a name from GC UI or `theme`. `ink` is the color of the text around the picture.

An outline is written as in SVG, with whole positions: `M` starts, `L` `H` `V` draw lines, `C` `Q` draw curves, and `Z` closes. Arcs and the lowercase forms are not read. A part drawn in the other direction makes a hole.

A picture keeps its shape. Set `width` or `height`, and the other side follows.

## 10. Components

```text
component Row(name: text, state: text, tone: word = positive) {
  item {
    text "{name}" { width: fill }
    badge "{state}" { tone: {tone} }
    slot
  }
}

Row(name: "Drive", state: "Running")
```

Parameters are `text`, `number`, `color`, `yesno` or `word`. A parameter without a default is required. What is written in the block of a use goes where `slot` is. A component can't contain itself, and a page can't grow past 20,000 elements.

## 11. Data and repeating

`data` is a small table with typed columns. Each line is one row, with its values in order. A column with a default can be left out at the end of a row.

```text
data services(name: text, state: text, tone: word = positive) {
  "Drive"  "Running"
  "Search" "Paused"  neutral
}

list {
  each service in services when service.state != "Hidden" {
    when not service.first { divider }
    item {
      text "{service.number}. {service.name}" { width: fill }
      badge "{service.state}" { tone: {service.tone} }
    }
  } else {
    text "No services yet"
  }
}
```

Every row also has `number`, counting from 1, and `first` and `last`, which are `yes` or `no`. They count the rows that passed `when`. `else` is what people see when there are none. A row's values are only known inside its `each`. One list can sit inside another: `each s in steps when s.memo == {m.id}` takes the steps that belong to one memo.

A host can put live data in place of these rows. In JSON, each name holds a list of objects:

```json
{ "services": [ { "name": "Drive", "state": "Running" } ] }
```

The columns in the file are the contract, and data that does not match is an error. Live data can only become text, numbers, colors and names. It can't add elements, properties or parameters.

## 12. Text made of parts

```text
text {
  "Devices are signed out after "
  strong "90 days"
  " without use. "
  link "Change this" { to: "settings/sign-out" }
}
```

The parts are joined exactly as written, so spaces belong inside the quotes. A text can hold plain text, `strong` and `link`. It reads as one sentence to assistive technology, with a stop for each link.

## 13. What the checker refuses

Errors stop a page from being drawn. Warnings do not.

| Code | Level | Reason |
| --- | --- | --- |
| `syntax` `element` `property` `value` `color` `style` `component` `name` `condition` `data` `place` | error | The file can't be read as meant |
| `contrast` | error | Text below 4.5 to 1, or 3 to 1 when large, following WCAG 2.2 |
| `alt` | error | An image with neither `alt` nor `decorative: yes` |
| `name` | error | A page, button, link, field, toggle or meter without a name |
| `id` | error | The same `id` on two lines |
| `size` | error | The page is too large or takes too long to lay out |
| `overflow` `tight` `cut` | warning | Content does not fit, a word is broken or a label is cut short, at one of the widths checked |
| `picture` | error | A picture that can't be drawn. An image that names a picture the file does not have is a warning |
| `icon` | error | GC UI has no icon with this name. `none` means no icon |
| `version` | error | The file uses something newer than the version it says it is written in |
| `scroll` | warning | A part is meant to scroll, but nothing limits its height |
| `outline` | warning | A heading skips a level, or an item is not in a list |
| `table` | warning | A row has more or fewer cells than the others |
| `target` | warning | Something to press is smaller than 44 by 44 points |
| `lang` `action` `scale` `small-text` `glyph` `unused` | warning | Likely mistakes |

Passing these checks does not make a page accessible. It removes common mistakes; people still have to test it.

## 14. Safety

A USML file is data. It can't run code, open a file, reach a network or read the time. `action` names something the host application may do; the host decides whether to do it.

A field with `secret: yes` always shows twelve dots, or fewer where there is no room, so its picture gives away neither the value nor its length. The value is also left out of the outline and out of SVG files. It is still in the source and in what `usml why` prints, so a real secret must never be written in a USML file.

## 15. Known limits of 0.4

- Pages can't be interacted with. A part that scrolls is drawn at its top. A list of choices is drawn closed. There is no focus, typing or state
- Latin letters and common symbols only. No right-to-left text, no text shaping, no kerning
- `lines` does not shorten a text made of parts, and such a text does not get balanced line endings
- No table cells that span columns, and `sort` shows the order without changing it
- Pictures are made of filled shapes. There are no photos, gradients or outlines with a width
- No charts or animation
- One built-in font for words and one for codes
