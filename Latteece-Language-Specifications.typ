#set document(
  title: [ Latteece Language Specification ],
  author: ("lomination",),
)

#let heading-numbering = "1.1"
#set heading(numbering: heading-numbering)

// ---------- SHOW RULES ---------- //

#show raw.where(lang: "latteece"): it => {
  show regex("\b(place|fill|where|chance|on|random)\b"): kw => text(
    fill: rgb("#d73a49"),
    weight: "bold",
    kw,
  )
  show regex("\b(define|rule|as|constant|function)\b"): kw => text(
    fill: rgb("#834bd0"),
    weight: "bold",
    kw,
  )
  show regex("#[^\n]*"): comment => text(
    fill: rgb("#32ab40"),
    comment,
  )
  it.text
}

#show raw.where(lang: "pseudo"): it => {
  show regex("\b(for +each|in|place|where|random|and)\b"): kw => text(
    fill: rgb("#d73a49"),
    weight: "bold",
    kw,
  )
  show regex("\b(new +run|no +layer +copy)\b"): kw => text(
    fill: rgb("#834bd0"),
    weight: "bold",
    kw,
  )
  show regex("\b(temporary +tile|eraser)\b"): kw => text(
    fill: rgb("#3a6cd7"),
    style: "italic",
    kw,
  )
  show regex("#[^\n]*"): comment => text(
    fill: rgb("#32ab40"),
    comment,
  )
  it.text
}

#show raw.where(lang: "ddnet"): it => {
  show regex("\b(Index|Pos|Random)\b"): kw => text(
    fill: rgb("#d73a49"),
    weight: "bold",
    kw,
  )
  show regex("\b(NewRun|NoDefaultRule)\b"): kw => text(
    fill: rgb("#834bd0"),
    weight: "bold",
    kw,
  )
  show regex("\b(INDEX|NOTINDEX|OR)\b"): kw => text(
    fill: rgb("#3a6cd7"),
    weight: "bold",
    kw,
  )
  show regex("#[^\n]*"): comment => text(
    fill: rgb("#32ab40"),
    comment,
  )
  it.text
}

#show title: it => {
  set text(size: 30pt)
  align(horizon)[ #it ]
}

#let to-string(content) = {
  if content == none {
    ""
  } else if type(content) == str {
    content
  } else if content.has("text") {
    content.text
  } else if content.has("children") {
    content.children.map(to-string).join("")
  } else if content.has("body") {
    to-string(content.body)
  } else {
    ""
  }
}

#show heading: it => {
  let key = lower(to-string(it).replace(" ", "-"))
  return [
    #it
    #v(-1em)
    #figure(
      kind: "heading",
      numbering: (..numbers) => numbering(heading-numbering, ..(counter(heading).get())),
      supplement: "Section",
    )[]
    #label(key)
  ]
}

#show heading.where(level: 1): it => {
  text(size: 22pt)[ #it ]
}

#show heading.where(level: 2): it => {
  text(size: 18pt)[ #it ]
}

#show heading.where(level: 3): it => {
  text(size: 16pt)[ #it ]
}

#show heading.where(level: 4): it => {
  text(size: 14pt)[ #it ]
}

#set table(
  stroke: luma(180),
  fill: (x, y) => if y == 0 { rgb("#e6e6e6") } else { rgb("#f6f6f6") },
)

#set table.cell(breakable: false)

// ---------- FUNCTION DEFINITIONS ---------- //

#let scala(code) = { raw(code, block: true, lang: "scala") }
#let scala-line(code) = { raw(code, block: false, lang: "scala") }

#let pseudo(code) = { raw(code, block: true, lang: "pseudo") }
#let pseudo-line(code) = { raw(code, block: false, lang: "pseudo") }

#let ddnet(code) = { raw(code, block: true, lang: "ddnet") }
#let ddnet-line(code) = { raw(code, block: false, lang: "ddnet") }

// ---------- BEGINNING OF DOCUEMENT ---------- //

#{
  set text(size: 20pt)
  align(horizon)[
    #title()
    lomination
  ]
  pagebreak(weak: true)
}

#{
  outline(title: "Contents", depth: 3)
}

#set page(
  header: {
    set text(fill: rgb("#4e4e4e"))
    grid(
      columns: (1fr, 1fr),
      align: (left, right),
      [ Latteece Language Specification ],
      context {
        let current-page = here().page()
        let all-h1 = query(heading.where(depth: 1))
        let on-page = all-h1.filter(h => h.location().page() == current-page)
        let before-page = all-h1.filter(h => h.location().page() < current-page)

        if on-page != () {
          on-page.first().body
        } else if before-page != () {
          before-page.last().body
        } else {
          []
        }
      },
    )
    line(length: 100%, stroke: black + 0.5pt)
  },
  footer: {
    line(length: 100%, stroke: black + 0.5pt)
    set text(fill: rgb("#4e4e4e"))
    grid(
      columns: (1fr, 1fr, 1fr),
      align: (left, center, right),
      [ ],
      context counter(page).display(
        "1 / 1",
        both: true,
      ),
      [ ],
    )
  },
)

= Introduction

== Organization

This report is organised following the Latteece compilation process:

1. Lexing (@lexing)
2. Preprocessing (@preprocessing)
3. Parsing (@parsing)
4. Writing (@writing)

= Lexing

== Segementation

== Tokenization

== Special Token Handling

= Preprocessing

== Extraction

== Application

= Parsing

= Writing

#link(label("writing"))[EEE]

This section describes how Latteece abstract syntax tree is converted to DDNet automapper rules.

== Foreword

In this section, it is required to describe the output DDNet rules code. For convinience and clarity, it is not represented using the DDNet rules format directly. However, it used a pseudo DDNet rules format.

A simple #ddnet-line("Index") statement in DDNet rules is denoted by the #pseudo-line("place") pseudo DDNet rules keyword. The #ddnet-line("Index") statement is often coupled with some conditions and a chance. These parameters are specified respectively with the #pseudo-line("where") and the #pseudo-line("random") keywords.

For instance, the following pseudo DDNet rules would denote the following DDNet rules.

#table(
  columns: (1fr, 1fr),
  inset: 7pt,
  table.header([Pseudo DDNet Rules], [Equivalent DDNet Rules]),
  ```pseudo
  place tile
  where condition
  random chance
  ```,
  ```ddnet
  Index {tile}
  {condition}
  Random {chance}
  ```,
)

In the pseudo DDNet rules language, the tiles, conditions and chances are abstracted since there is no need to consider them in the language. However, the writing procedure of these objects is covered in the //#link(label("writing"))[EEE]

It implements #pseudo-line("for each") loops.

== AST Processing

== Writing of the Place Command

=== The Place Command

The fill command is defined as follows.

```scala
case class Place(
    tiles: Seq[(Pos, Seq[(Tile, Chance)])],
    condition: Option[Condition],
    chance: Chance
) extends Command
```

Once processed by the writer, it is stored as a #scala-line("ProcessedFill") class defined as follows, where:
- the chances of the `tiles` field are converted from absolute probabilities to conditional probabilities,
- the condition is converted to a dijuntion.

```scala
case class ProcessedPlace(
    tiles: Seq[(Pos, Seq[(Tile, Chance)])],
    disjunction: Disjunction,
    chance: Chance
)
```

// for pattern in [ 'No', 'Yes' ]:
//     for max_target in [ '1', '2', 'Any']:
//         for condition in [ 'None', 'conjunction', 'disjunction' ]:
//             for chance in [ 'None', 'Any' ]:
//                 print(f"conditions(pattern: \"{pattern}\", max-target: \"{max_target}\", cond: \"{condition}\", chance: \"{chance}\"),")


=== Implementations

#{
  show table.cell: set text(size: 10pt)

  let conditions(pattern: none, max-target: none, cond: none, chance: none) = {
    table(
      columns: (1fr, 1fr),
      rows: (auto, auto, auto, auto),
      align: (left + horizon, left + horizon),
      fill: rgb("#f6f6f6"),
      stroke: (x, y) => {
        let tb = (:)
        let rl = (:)
        if y == 0 {
          tb = (top: luma(180), bottom: 0.5pt + luma(180))
        } else if y > 1 {
          tb = (top: 0.5pt + luma(180), bottom: luma(180))
        }
        if x == 0 {
          rl = (left: luma(180), right: 0.5pt + luma(180))
        } else {
          rl = (left: 0.5pt + luma(180), right: luma(180))
        }
        return tb + rl
      },
      [*Allow Pattern*], [ #pattern ],
      [*Max Target \#*], [ #max-target ],
      [*Condition*], [ #cond ],
      [*Chance*], [ #chance ],
    )
  }

  table(
    columns: (2fr, 1fr),
    inset: (6pt, 0pt),
    align: (horizon, center + horizon, center + horizon, center + horizon),
    table.header([*Approach*], [*Conditions*]),
    [
      ```pseudo
      place tile
      ```
    ],
    conditions(pattern: "No", max-target: "1", cond: "None", chance: "None"),

    [
      ```pseudo
      place tile random chance
      ```
    ],
    conditions(pattern: "No", max-target: "1", cond: "None", chance: "Any"),

    [
      ```pseudo
      place tile where condition
      ```
    ],
    conditions(pattern: "No", max-target: "1", cond: "Conjunction", chance: "None"),

    [
      ```pseudo
      place tile where condition random chance
      ```
    ],
    conditions(pattern: "No", max-target: "1", cond: "Conjunction", chance: "Any"),

    [
      ```pseudo
      for each conjunction in condition
        place tile where conjunction
      ```
    ],
    conditions(pattern: "No", max-target: "1", cond: "Disjunction", chance: "None"),

    [
      ```pseudo
      # May induce probability irregularities
      for each conjunction in condition
        place tile where conjunction random chance
      ```
    ],
    conditions(pattern: "No", max-target: "1", cond: "Disjunction", chance: "Any"),

    [
      ```pseudo
      place first tile
      place second tile random 50%
      ```
    ],
    conditions(pattern: "No", max-target: "2", cond: "None", chance: "None"),

    [
      ```pseudo
      place temporary tile random chance
      new run
      place first tile where temporary tile
      place second tile where temporary tile random 50%
      ```
    ],
    conditions(pattern: "No", max-target: "2", cond: "None", chance: "Any"),

    [
      ```pseudo
      place temporary tile where condition
      new run
      place first tile where temporary tile
      place second tile where temporary tile random 50%
      ```
    ],
    conditions(pattern: "No", max-target: "2", cond: "Conjunction", chance: "None"),

    [
      ```pseudo
      place temporary tile where condition random chance
      new run
      place first tile where temporary tile
      place second tile where temporary tile random 50%
      ```
    ],
    conditions(pattern: "No", max-target: "2", cond: "Conjunction", chance: "Any"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
      new run
      place first tile where temporary tile
      place second tile where temporary tile random 50%
      ```
    ],
    conditions(pattern: "No", max-target: "2", cond: "Disjunction", chance: "None"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
          random chance
      new run
      place first tile where temporary tile
      place second tile where temporary tile random 50%
      ```
    ],
    conditions(pattern: "No", max-target: "2", cond: "Disjunction", chance: "Any"),

    [
      ```pseudo
      place temporary tile
      new run
      for each tile and local chance in targets
        place tile
          where temporary tile
          random local chance
        new run
      # The last new run is not necessary and shoud be avoided
      ```
    ],
    conditions(pattern: "No", max-target: "Any", cond: "None", chance: "None"),

    [
      ```pseudo
      place temporary tile random chance
      new run
      for each tile and local chance in targets
        place tile
          where temporary tile
          random local chance
        new run
      # The last new run is not necessary and shoud be avoided
      ```
    ],
    conditions(pattern: "No", max-target: "Any", cond: "None", chance: "Any"),

    [
      ```pseudo
      place temporary tile
        where condition
      new run
      for each tile and local chance in targets
        place tile
          where temporary tile
          random local chance
        new run
      # The last new run is not necessary and shoud be avoided
      ```
    ],
    conditions(pattern: "No", max-target: "Any", cond: "Conjunction", chance: "None"),

    [
      ```pseudo
      place temporary tile
        where condition
        random chance
      new run
      for each tile and local chance in targets
        place tile
          where temporary tile
          random local chance
        new run
      # The last new run is not necessary and shoud be avoided
      ```
    ],
    conditions(pattern: "No", max-target: "Any", cond: "Conjunction", chance: "Any"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
      new run
      for each tile and local chance in targets
        place tile
          where temporary tile
          random local chance
        new run
      # The last new run is not necessary and shoud be avoided
      ```
    ],
    conditions(pattern: "No", max-target: "Any", cond: "Disjunction", chance: "None"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
          random chance
      new run
      for each tile and local chance in targets
        place tile
          where temporary tile
          random local chance
        new run
      # The last new run is not necessary and shoud be avoided
      ```
    ],
    conditions(pattern: "No", max-target: "Any", cond: "Disjunction", chance: "Any"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "1", cond: "None", chance: "None"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps
        random chance
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "1", cond: "None", chance: "Any"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where condition
          and enough space
          and no overlaps
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "1", cond: "Conjunction", chance: "None"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where condition
          and enough space
          and no overlaps
        random chance
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "1", cond: "Conjunction", chance: "Any"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
            and enough space
      new run
      place eraser
        where temporary tile
          and overlaps
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "1", cond: "Disjunction", chance: "None"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
            and enough space
      new run
      place eraser
        where temporary tile
          and overlaps
      new run
      place eraser
        where temporary tile
        random 1 - chance
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "1", cond: "Disjunction", chance: "Any"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps
      new run
      for each targets and pos in pattern
        place first tile
          where -pos is temporary tile
        place second tile
          where -pos is temporary tile
          random 50%
      ```
    ],
    conditions(pattern: "Yes", max-target: "2", cond: "None", chance: "None"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps
        random chance
      new run
      for each targets and pos in pattern
        place first tile
          where -pos is temporary tile
        place second tile
          where -pos is temporary tile
          random 50%
      ```
    ],
    conditions(pattern: "Yes", max-target: "2", cond: "None", chance: "Any"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where condition
          and enough space
          and no overlaps
      new run
      for each targets and pos in pattern
        place first tile
          where -pos is temporary tile
        place second tile
          where -pos is temporary tile
          random 50%
      ```
    ],
    conditions(pattern: "Yes", max-target: "2", cond: "Conjunction", chance: "None"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where condition
          and enough space
          and no overlaps
        random chance
      new run
      for each targets and pos in pattern
        place first tile
          where -pos is temporary tile
        place second tile
          where -pos is temporary tile
          random 50%
      ```
    ],
    conditions(pattern: "Yes", max-target: "2", cond: "Conjunction", chance: "Any"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
            and enough space
      new run
      place eraser
        where temporary tile
          and overlaps
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "2", cond: "Disjunction", chance: "None"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
            and enough space
      new run
      place eraser
        where temporary tile
          and overlaps
      new run
      place eraser
        where temporary tile
        random 1 - chance
      new run
      for each tile and pos in pattern
        place tile where -pos is temporary tile
      ```
    ],
    conditions(pattern: "Yes", max-target: "2", cond: "Disjunction", chance: "Any"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps
      new run
      for each pos and target in pattern
        place temporary tile +1
          where -pos is temporary tile
        for each tile and chance in target
          place tile
            where temporary tile +1
            random chance
          new run
      ```
    ],
    conditions(pattern: "Yes", max-target: "Any", cond: "None", chance: "None"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps
        random chance
      new run
      for each pos and target in pattern
        place temporary tile +1
          where -pos is temporary tile
        for each tile and chance in target
          place tile
            where temporary tile +1
            random chance
          new run
      ```
    ],
    conditions(pattern: "Yes", max-target: "Any", cond: "None", chance: "Any"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps and condition
      new run
      for each pos and target in pattern
        place temporary tile +1
          where -pos is temporary tile
        for each tile and chance in target
          place tile
            where temporary tile +1
            random chance
          new run
      ```
    ],
    conditions(pattern: "Yes", max-target: "Any", cond: "Conjunction", chance: "None"),

    [
      ```pseudo
      no layer copy
      place temporary tile
        where enough space and no overlaps and condition
        random chance
      new run
      for each pos and target in pattern
        place temporary tile +1
          where -pos is temporary tile
        for each tile and chance in target
          place tile
            where temporary tile +1
            random chance
          new run
      ```
    ],
    conditions(pattern: "Yes", max-target: "Any", cond: "Conjunction", chance: "Any"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
            and enough space
      new run
      place eraser
        where temporary tile
          and overlaps
      new run
      for each pos and target in pattern
        place temporary tile +1
          where -pos is temporary tile
        for each tile and chance in target
          place tile
            where temporary tile +1
            random chance
          new run
      ```
    ],
    conditions(pattern: "Yes", max-target: "Any", cond: "Disjunction", chance: "None"),

    [
      ```pseudo
      for each conjunction in condition
        place temporary tile
          where conjunction
            and enough space
      new run
      place eraser
        where temporary tile
          and overlaps
      new run
      place eraser
        where temporary tile
        random 1 - chance
      new run
      for each pos and target in pattern
        place temporary tile +1
          where -pos is temporary tile
        for each tile and chance in target
          place tile
            where temporary tile +1
            random chance
          new run
      ```
    ],
    conditions(pattern: "Yes", max-target: "Any", cond: "Disjunction", chance: "Any"),
  )

  pagebreak()
}


== Writing of the Fill Command

=== The Fill command

The fill command is defined as follows.

```scala
case class Fill(
  tiles: Seq[(TileType, Seq[(Tile, Chance)])],
  condition: Option[Condition],
  chance: Chance,
  connectedDiagonals: Boolean
) extends Command
```

Once processed by the writer, it is stored as a `ProcessedFill` class defined as follows, where:
- the chances of the `tiles` field are converted from absolute probabilities to conditional probabilities,
- the condition is converted to a dijuntion.

```scala
case class ProcessedFill(
    tiles: Seq[(TileType, Seq[(Tile, Chance)])],
    disjunction: Disjunction,
    chance: Chance,
    connectedDiagonals: Boolean
)
```

=== Some limitations

One of the main limitation is the force new run on more than 2 targets. The goal is to place three tiles randomly. Each tile is associated with a certain chance to appear.

In such situation, the first tile can be placed ignoring its associated chance, since the other tiles are supposed to cover it in the end. Then the second can be placed with its associated chance. Finally, in order to place the third tile, the positions on which it will be placed needs to be occupied by the first tile and not by the second. In the latter case, it would erase the second tile and therefore change the expected appearance rate initially specified for the second tile. Therefore, the rules engine needs to be aware of where the second tiles were placed. Thus, a new run is required.

This causes problems because in many situations, the commands require that no new run is executed in the middle of its instructions. Moreover, since multiple targets can be used in both the place and fill commands, this situation happens quite frequently.

=== Implementations

#{
  show table.cell: set text(size: 10pt)

  let conditions = (
    tiles: (
      single: [ Singe target per tile type ],
      double: [ At most 2 targets per tile type ],
    ),
    disjunction: (
      no: [ No condition ],
      single: [ Single conjunction ],
    ),
    chance: (
      always: [ No chance ],
    ),
    no: "_",
  )

  table(
    columns: (1.5fr, 1fr, 1fr, 1fr),
    inset: 6pt,
    align: (horizon, center + horizon, center + horizon, center + horizon),
    table.header(
      table.cell(rowspan: 2, [*Best Approaches*]),
      table.cell(colspan: 3, [*Conditions*]),
      [*`tiles`*],
      [*`disjunction`*],
      [*`chance`*],
    ),
    [
      - #link(label("approach-layer-fill"))[ Layer Fill ]
    ],
    conditions.tiles.single,
    conditions.disjunction.no,
    conditions.chance.always,

    [
      - #link(label("approach-naive-approach"))[ Naive Approach ]
      - #link(label("approach-naive-approach-with-temporary-tile"))[ Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.single,
    conditions.disjunction.no,
    conditions.no,

    [
      - #link(label("approach-naive-approach"))[ Naive Approach ]
      - #link(label("approach-naive-approach-with-temporary-tile"))[ Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.single,
    conditions.disjunction.single,
    conditions.chance.always,

    [
      - #link(label("approach-naive-approach"))[ Naive Approach ]
      - #link(label("approach-naive-approach-with-temporary-tile"))[ Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.single,
    conditions.disjunction.single,
    conditions.no,

    [
      - #link(label("approach-naive-approach"))[ Naive Approach ]
      - #link(label("approach-naive-approach-with-temporary-tile"))[ Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.single,
    conditions.no,
    conditions.chance.always,

    [
      - #link(label("approach-naive-approach-with-temporary-tile"))[ Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.single,
    conditions.no,
    conditions.no,

    [
      - ???
    ],
    conditions.tiles.double,
    conditions.disjunction.no,
    conditions.chance.always,

    [
      - ???
    ],
    conditions.tiles.double,
    conditions.disjunction.no,
    conditions.no,

    [
      - #link(label("approach-extended-naive-approach"))[ Extended Naive Approach ]
      - #link(
          label("approach-extended-naive-approach-with-temporary-tile"),
        )[ Extended Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.double,
    conditions.disjunction.single,
    conditions.chance.always,

    [
      - #link(
          label("approach-extended-naive-approach-with-temporary-tile"),
        )[ Extended Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.double,
    conditions.disjunction.single,
    conditions.no,

    [
      - #link(label("approach-extended-naive-approach"))[ Extended Naive Approach ]
      - #link(
          label("approach-extended-naive-approach-with-temporary-tile"),
        )[ Extended Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.double,
    conditions.no,
    conditions.chance.always,

    [
      - #link(
          label("approach-extended-naive-approach-with-temporary-tile"),
        )[ Extended Naive Approach with Temporary Tile ]
    ],
    conditions.tiles.double,
    conditions.no,
    conditions.no,

    [
      - ???
    ],
    conditions.no,
    conditions.disjunction.no,
    conditions.chance.always,

    [
      - ???
    ],
    conditions.no,
    conditions.disjunction.no,
    conditions.no,

    [
      - #link(label("approach-temporary-tile-approach"))[ Temporary Tile Approach ]
    ],
    conditions.no,
    conditions.disjunction.single,
    conditions.chance.always,

    [
      - #link(label("approach-temporary-tile-approach"))[ Temporary Tile Approach ]
    ],
    conditions.no,
    conditions.disjunction.single,
    conditions.no,

    [
      - #link(label("approach-temporary-tile-approach"))[ Temporary Tile Approach ]
    ],
    conditions.no,
    conditions.no,
    conditions.chance.always,

    [
      - #link(label("approach-temporary-tile-approach"))[ Temporary Tile Approach ]
    ],
    conditions.no,
    conditions.no,
    conditions.no,
  )

  pagebreak()
}



=== Layer Fill <approach-layer-fill>

This approach simply fills the tile layer with the given tile associated with the plain tile type. It does not actually create a Latteece fill command pattern but needs to be taken into account during the writing process of the compilation.

```pseudo
place main tile
```

=== Naive Approach <approach-naive-approach>

This is a simple and intuitive approach where the arguments are hierarchical Requires a  single target per tile type

```pseudo
for each tile type in all tile types
  for each direction in directions associated to tile type
    for each conjunction in disjunction
      place tile
        on conjunction mapped to tile type pattern
        with given chance
```
advantages: [
- no new runs
- no temporary tile
],
disadvantages: [
- may create some overhead for complex conditions
- may not properly respect given chance if some conjunctions have non-empty intersection
],

=== Naive Approach with Temporary Tile <approach-naive-approach-with-temporary-tile>
assumptions: (
tiles: "Single target per tile type",
),
steps: ```pseudo
for each conjunction in disjunction
  place temporary tile
    on conjunction
    with given chance
new run
for each tile type in all tile types
  for each direction in directions associated to tile type
    place tile on temporary tile
```,
advantages: [
- less overhead for complex conditions since condition is calculated only once for the tmp tile
- better handling of custom chance and disjunctions
],
disadvantages: [
- requires a temporary tile
- new run
],

=== Extended Naive Approach <approach-extended-naive-approach>

assumptions: (
tiles: "At most two target per tile type",
chance: "No chance",
),
steps: ```pseudo
for each tile type in all tile types
  for each direction in directions associated to tile type
    for each conjunction in disjunction
      place first tile
        on conjunction mapped to tile type pattern
        with 100% chance
// Separate the placing to avoid overlaps
for each tile type in all tile types
  for each direction in directions associated to tile type
    for each conjunction in disjunction
      place second tile
        on conjunction mapped to tile type pattern
        with associated chance
```,
advantages: [
- no new runs
- no temporary tile
],
disadvantages: [
- may create some overhead for complex conditions
- may not properly respect given target chance if some conjunctions have non-empty intersection
],

=== Extended Naive Approach with Temporary Tile <approach-extended-naive-approach-with-temporary-tile>

assumptions: (
tiles: "At most two target per tile type",
),
steps: ```pseudo
for each conjunction in disjunction
  place temporary tile
    on conjunction
    with given chance
new run
for each tile type in all tile types
  for each direction in directions associated to tile type
    place first tile on temporary tile with 100% chance
    place second tile on temporary tile with associated chance
```,
advantages: [
- less overhead for complex conditions since condition is calculated only once for the tmp tile
- better handling of custom chance and disjunctions
],
disadvantages: [
- requires a temporary tile
- new run
],

=== Two Passes Approach <approach-two-passes-approach>

assumptions: [],
steps: ```pseudo
// Use Naive Approach (ignoring multiple targets for now)
for each tile type in all tile types
  for each direction in directions associated to tile type
    for each conjunction in disjunction
      place main target
        on conjunction mapped to tile type pattern
        with given chance
new run
// Add multiple targets afterward
for each tile type in all tile types
  for each direction in directions associated to tile type
    for each tile in secondary targets
      place tile on main target with associated chance
```,
advantages: [
- no temporary tile
],
disadvantages: [
- can cause unexpected behaviors if the initial layer state contains the main targets
- new run
],

=== Temporary Tile Approach <approach-temporary-tile-approach>

assumptions: [],
steps: ```pseudo
for each conjunction in disjunction
  place temporary tile
    on conjunction
    with given chance
new run
for each tile type in all tile types
  for each direction in directions associated to tile type
    for each tile, associated chance in targets
      place tile
        on temporary tile
        with associated  chance
```,
disadvantages: [
- requires a temporary tile
- new run
],

== Other Objects Writing

