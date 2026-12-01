#import "../config.typ": writer_jan, write_slide_time

#set text(hyphenate: true)

= Thread-Architektur
//Jan


== Rollen für Paketweiterleitung

#let color-left = rgb("#2d579c")
#let color-right = rgb("#00afd8")

// Einstellungen
#let layout-height = 360pt
#let image-width = 350pt

#block(
  width: 100%,
  height: layout-height,
)[
  // Bild im Hintergrund, exakt mittig
  #place(
    right + horizon,
  )[
    #image(
      "../images/03_Paketweiterleitung.png",
      width: image-width,
    )

        #v(-0pt)
  #move(dx:-90pt)[
          #text(
        size: 10pt,
        fill: gray,

      )[
        
        Quelle: #link(
          "https://openthread.io/guides/thread-primer/node-roles-and-types"
        )[OpenThread – Node Roles and Types]
      ]
  ]
  ]

  // Textspalten im Vordergrund
  #grid(
    columns: (1fr, 1.2fr),
    rows: (1fr, 1fr),
    gutter: 16pt,

    // Links
    [
      #block(
        width: 100%,
        fill: color-left,
        radius: 5pt,
        inset: 10pt,
      )[
        #align(center)[
          #text(fill: white, weight: "bold")[
            Mesh Extender
          ]
        ]
      ]

      #v(0.8em)

      - Leitet Pakete anderer Geräte weiter
      - Kann als Parent für End Devices dienen
      - Funkempfänger dauerhaft aktiv
    ],

    // Mitte bleibt leer
    [],

    // Rechts
    [
      #block(
        width: 100%,
        fill: color-right,
        radius: 5pt,
        inset: 10pt,
      )[
        #align(center)[
          #text(fill: white, weight: "bold")[
            End Device
          ]
        ]
      ]

      #v(0.8em)

      - Genau einem Parent zugeordnet
      - Keine Weiterleitung fremder Pakete
      - Funkempfänger je nach Typ dauerhaft aktiv oder zeitweise aus
    ],
  )
]


== Gerätetypen

#let color-left = rgb("#ffffff")
#let color-right = rgb("#ffffff")

#let layout-height = 360pt
#let image-width = 325pt

#block(
  width: 100%,
  height: layout-height,
)[
  // Bild im Hintergrund, exakt mittig
  #place(
    right + horizon,
  )[
    #image(
      "../images/03_Gerätetypen.png",
      width: image-width,
    )
      #v(-0pt)
  #move(dx:-75pt)[
          #text(
        size: 10pt,
        fill: gray,

      )[
        
        Quelle: #link(
          "https://openthread.io/guides/thread-primer/node-roles-and-types"
        )[OpenThread – Node Roles and Types]
      ]
  ]
  ]

  // Textspalten im Vordergrund
  #grid(
    columns: (1fr, 1.2fr),
    rows: (1fr, 1fr),
    gutter: 16pt,

    // Links
    [
      #block(
        width: 100%,
        fill: color-left,
        radius: 1pt,
        inset: 10pt,
        stroke: 3pt + black,
      )[
        #align(center)[
          #text(fill: black, weight: "bold")[
            Full Thread Device
          ]
        ]
      ]

      #v(-0.5em)

      - ECD: Router oder Standby End Device
      - FED: ausschließlich End Device
      - Funkempfänger dauerhaft aktiv
      - Verwaltet IPv6-Adresszuordnungen
    ],

    // Mitte bleibt leer
    [],

    // Rechts
    [
      #block(
        width: 100%,
        fill: color-right,
        radius: 1pt,
        inset: 10pt,
        stroke: 3pt + black,
      )[
        #align(center)[
          #text(fill: black, weight: "bold")[
            Minimal Thread Device
          ]
        ]
      ]

      #v(-0.5em)

      - Ausschließlich End Device
      - Sendet alle Nachrichten über den Parent
      - MED: Funkempfänger dauerhaft aktiv
      - SED: Funkempfänger zeitweise aus
    ],
  )
]




== ECD Up- und Downgrading

#let color-ecd = rgb("#2d579c")
#let color-extender = rgb("2d579c")
#let color-arrow = rgb("#000000")

#let layout-height = 360pt
#let image-width = 60%

#block(
  width: 100%,
  height: layout-height,
)[
  // Netzwerkgrafik rechts
  #place(right + horizon)[
    #image(
      "../images/03_Upgrade.png",
      width: image-width,
    )
      #v(-0pt)
  #move(dx:-150pt)[
          #text(
        size: 10pt,
        fill: gray,

      )[
        
        Quelle: #link(
          "https://openthread.io/guides/thread-primer/node-roles-and-types"
        )[OpenThread – Node Roles and Types]
      ]
  ]
  ]

  // Textbereich links
  #grid(
    columns: (1fr,),
    rows: (1fr,),
    align: left + top,

    [
      #block(width: 37.5%)[

        #text(weight: "bold", size: 22pt)[
          Upgrade:
        ]

        #v(0.8em)

        // Ausgangszustand: stark abgerundet
        #block(
          width: 100%,
          fill: color-ecd,
          radius: 25pt,
          inset: 14pt,
        )[
          #align(center)[
            #text(fill:white)[
              *Standby ECD*

            #text(size: 14pt)[End Device]
            ]
            
          ]
        ]

        // Pfeil mit Trigger
        #grid(
          columns: (25%, 75%),
          align: center + horizon,

          [
            #text(
              size: 65pt,
              fill: color-arrow,
            )[#sym.arrow.b]
          ],

          [
            #align(left)[

              Beitrittsversuch eines neuen Geräts
            ]
          ],
        )

        // Zielzustand: Achteck
        #block(
          width: 100%,
          height: 65pt,
        )[
          #layout(size => {
            let w = size.width
            let h = 65pt
            let c = 15pt

            place(top + left)[
              #polygon(
                fill: color-extender,
                stroke: none,
                (c, 0pt),
                (w - c, 0pt),
                (w, c),
                (w, h - c),
                (w - c, h),
                (c, h),
                (0pt, h - c),
                (0pt, c),
              )
            ]
          })

          #place(center + horizon)[
            #text(fill: white)[
              *Mesh Extender*

              #text(size: 14pt)[Aktive Routerrolle]
            ]
          ]
        ]
      ]
    ]
  )
]

== ECD Up- und Downgrading

#let color-ecd = rgb("#2d579c")
#let color-extender = rgb("#2d579c")
#let color-arrow = rgb("#000000")

#let layout-height = 360pt
#let image-width = 60%

#block(
  width: 100%,
  height: layout-height,
)[
  // Netzwerkgrafik rechts
  #place(right + horizon)[
    #image(
      "../images/03_Downgrade.png",
      width: image-width,
    )
  #v(-0pt)
  #move(dx:-150pt)[
          #text(
        size: 10pt,
        fill: gray,

      )[
        
        Quelle: #link(
          "https://openthread.io/guides/thread-primer/node-roles-and-types"
        )[OpenThread – Node Roles and Types]
      ]
  ]

  ]
  

  // Textbereich links
  #grid(
    columns: (1fr,),
    rows: (1fr,),
    align: left + top,

    [
      #block(width: 37.5%)[

        #text(weight: "bold", size: 22pt)[
          Downgrade:
        ]

        #v(0.8em)

        // Ausgangszustand: Achteck
        #block(
          width: 100%,
          height: 65pt,
        )[
          #layout(size => {
            let w = size.width
            let h = 65pt
            let c = 15pt

            place(top + left)[
              #polygon(
                fill: color-extender,
                stroke: none,
                (c, 0pt),
                (w - c, 0pt),
                (w, c),
                (w, h - c),
                (w - c, h),
                (c, h),
                (0pt, h - c),
                (0pt, c),
              )
            ]
          })

          #place(center + horizon)[
            #text(fill: white)[
              *Mesh Extender*

              #text(size: 14pt)[Aktive Routerrolle]
            ]
          ]
        ]

        // Pfeil mit Trigger
        #grid(
          columns: (25%, 75%),
          align: center + horizon,

          [
            #text(
              size: 65pt,
              fill: color-arrow,
            )[#sym.arrow.b]
          ],

          [
            #align(left)[
              Mesh-Extender ohne Kind
            ]
          ],
        )

        // Zielzustand: stark abgerundet
        #block(
          width: 100%,
          fill: color-ecd,
          radius: 25pt,
          inset: 14pt,
        )[
          #align(center)[
            #text(fill: white)[
              *Standby ECD*

              #text(size: 14pt)[End Device]
            ]
          ]
        ]
      ]
    ]
  )
]

== Weitere Rollen: Leader und Border Router #writer_jan #write_slide_time("2:00")

#{
  // ========================================
  // ZENTRALE LAYOUTPARAMETER
  // ========================================

  let height-factor = 1.
  let sh(x) = x * height-factor

  // Farben
  let color-leader = rgb("#222222")
  let color-border = rgb("#2d579c")
  let color-box = rgb("#e5eff4")
  let color-text = rgb("#23373b")

  // Spalten und Abbildung
  let columns = (45%, 52.5%)
  let column-gap = 2.5%
  let image-width = 100%
  let image-height = 280pt

  // Abstände
  let box-pad = 9pt
  let box-gap = 30pt
  let header-pad = 6pt
  let header-gap = 8pt
  let list-gap = 5pt
  let section-gap = 10pt
  let source-gap = 3pt
  let summary-pad = 8pt

  // Schriftgrößen
  let body-size = 16pt
  let header-size = 20pt
  let summary-size = 15pt
  let source-size = 10pt
  let leading = 0.45em

  // ========================================
  // HILFSFUNKTION
  // ========================================

  let role-box(title, color, items) = block(
    width: 100%,
    fill: color-box,
    radius: 6pt,
    inset: (x: box-pad, y: sh(box-pad)),
    spacing: 0pt,
    breakable: false,
  )[
    #set text(size: body-size, fill: color-text)
    #set par(leading: leading)
    #set block(spacing: 0pt)

    #block(
      width: 100%,
      fill: color,
      radius: 4pt,
      inset: sh(header-pad),
    )[
      #align(center)[
        #text(
          size: header-size,
          weight: "bold",
          fill: white,
        )[#title]
      ]
    ]

    #v(sh(header-gap))

    #list(
      spacing: sh(list-gap),
      tight: true,
      ..items,
    )
  ]

  // ========================================
  // FOLIENLAYOUT
  // ========================================

  set block(spacing: 0pt)

  grid(
    columns: columns,
    gutter: column-gap,
    align: left + horizon,

    // ------------------------------------
    // TEXTBOXEN LINKS
    // ------------------------------------

    [
      #role-box(
        [Leader],
        color-leader,
        (
          [Verwaltet die Router einer Partition],
          [Koordiniert Router-ID-Zuweisungen],
          [Verwaltet und verteilt Network Data],
          [Genau einer pro Partition],
        ),
      )

      #v(sh(box-gap))

      #role-box(
        [Border Router],
        color-border,
        (
          [Verbindet Thread mit externen IP-Netzen],
          [Stellt Präfixe und Routen bereit],
          [Für das interne Mesh nicht erforderlich],
          [Mehrere pro Netzwerk möglich],
        ),
      )
    ],

    // ------------------------------------
    // ABBILDUNG RECHTS
    // ------------------------------------

    [
      #align(center)[
        #image(
          "../images/03_Router_Leader.png",
          width: image-width,
          height: sh(image-height),
          fit: "contain",
        )

        #v(sh(source-gap))

        #text(size: source-size, fill: gray)[
          Quelle: #link(
            "https://openthread.io/guides/thread-primer/node-roles-and-types#other-roles-and-types"
          )[OpenThread – Node Roles and Types]
        ]
      ]
    ],
  )

  v(sh(section-gap))

  // --------------------------------------
  // KERNAUSSAGE
  // --------------------------------------

  block(
    width: 100%,
    fill: color-border,
    radius: 6pt,
    inset: sh(summary-pad),
    breakable: false,
  )[
    #align(center)[
      #text(size: summary-size, fill: white)[
        Keine zentrale Vermittlungsstelle
        für das interne Mesh-Routing.
      ]
    ]
  ]
}

== Partitionen

#let color-box = rgb("#e5eff4")
#let color-summary = rgb("#2d579c")

#grid(
  columns: (40%, 57.5%),
  gutter: 2.5%,
  align: horizon + left,

  // Textbereich links
  [
    #set text(size: 18pt)
    #set par(
      leading: 0.5em,
      spacing: 0.6em,
      justify: false,
    )
    #set list(
      spacing: 8pt,
      tight: true,
    )

    // Box 1: Entstehung und Wiedervereinigung
    #block(
      width: 99%,
      fill: color-box,
      radius: 6pt,
      inset: 12pt,
      breakable: false,
      spacing: 0pt,
    )[
      #text(weight: "bold")[
        Entstehung & Wiedervereinigung
      ]

      #v(8pt)

      - Funkverbindung zwischen Gerätegruppen bricht ab
      - Netzwerk zerfällt in unabhängige Partitionen
      - Automatische Vereinigung bei erneuter Verbindung
    ]

    #v(30pt)

    // Box 2: Eigenständige Partitionen
    #block(
      width: 99%,
      fill: color-box,
      radius: 6pt,
      inset: 12pt,
      breakable: false,
      spacing: 0pt,
    )[
      #text(weight: "bold")[
        Eigenständige Partitionen
      ]

      #v(8pt)

      Jede Partition organisiert sich selbstständig:

      #v(6pt)

      - Eigener Leader
      - Eigene Router-ID-Zuweisungen
      - Eigene Network Data
    ]
  ],

  // Netzwerkgrafik und Kernaussage rechts
  [
    #align(center)[
      #image(
        "../images/03_Partitions.png",
        width: 110%,
      )

      #v(-25pt)

      #text(
        size: 10pt,
        fill: gray,
      )[
        Quelle: #link(
          "https://openthread.io/guides/thread-primer/node-roles-and-types#partitions"
        )[OpenThread – Node Roles and Types]
      ]
    ]

    #v(10pt)

    // Box 3: Kernaussage
    #block(
      width: 100%,
      fill: color-summary,
      radius: 6pt,
      inset: 12pt,
      breakable: false,
      spacing: 0pt,
    )[
      #set text(size: 18pt, fill: white)
      #set par(
        leading: 0.5em,
        spacing: 0.6em,
      )

      #text(weight: "bold")[
        Ein Netzwerk – mehrere Partitionen
      ]

      #v(8pt)

      Sicherheitsinformationen definieren das
      Netzwerk, Funkkonnektivität definiert
      die Partitionen.
    ]
  ],
)

== Gerätelimits 

// ========================================
// ZENTRALE HÖHENANPASSUNG
// ========================================

#let height-factor = 1.3

// Skalierungsfunktionen
#let h(value) = value * height-factor
#let s(value) = value * (1 + (height-factor - 1) * 0.5)

// ========================================
// FARBEN
// ========================================

// Farben der einzelnen Boxen
#let color-leader = rgb("#222222")
#let color-extender = rgb("#2d579c")
#let color-end-device = rgb("#00a9ce")
#let color-box = rgb("#e5eff4")
#let color-summary = rgb("#2d579c")
#let color-text = rgb("#23373b")

// Farben der Skala
#let color-upgrade = white
#let color-target = rgb("#2d579c")
#let color-downgrade = rgb("#c6d6e8")

// ========================================
// GRÖSSEN UND ABSTÄNDE
// ========================================

#let device-height = h(100pt)
#let corner-size = h(14pt)
#let device-gap = 12pt
#let section-gap = h(12pt)

#let number-size = s(34pt)
#let role-size = s(18pt)
#let description-size = s(13pt)

// ========================================
// FUNKTION FÜR DIE GERÄTEBOXEN
// ========================================

#let limit-box(
  number,
  role,
  description,
  color,
  angular: false,
  font-color: white,
) = layout(size => {
  let w = size.width
  let bh = device-height
  let c = corner-size

  block(
    width: w,
    height: bh,
    spacing: 0pt,
    breakable: false,
  )[
    // Hintergrund
    #place(top + left)[
      #if angular {
        polygon(
          fill: color,
          stroke: none,
          (c, 0pt),
          (w - c, 0pt),
          (w, c),
          (w, bh - c),
          (w - c, bh),
          (c, bh),
          (0pt, bh - c),
          (0pt, c),
        )
      } else {
        rect(
          width: w,
          height: bh,
          radius: bh / 2,
          fill: color,
          stroke: none,
        )
      }
    ]

    // Zahl
    #place(top + left, dy: h(9pt))[
      #block(width: w)[
        #align(center)[
          #text(
            size: number-size,
            weight: "bold",
            fill: font-color,
          )[#number]
        ]
      ]
    ]

    // Gerätebezeichnung
    #place(top + left, dy: h(48pt))[
      #block(width: w)[
        #align(center)[
          #text(
            size: role-size,
            weight: "bold",
            fill: font-color,
          )[#role]
        ]
      ]
    ]

    // Zusatzinformation
    #place(top + left, dy: h(72pt))[
      #block(width: w)[
        #align(center)[
          #text(
            size: description-size,
            fill: font-color,
          )[#description]
        ]
      ]
    ]
  ]
})

// ========================================
// GESAMTES FOLIENLAYOUT
// ========================================

#block(width: 100%)[
  #set block(spacing: 0pt)
  #set par(leading: 0.5em, spacing: 0pt)

  #text(size: s(18pt), weight: "bold")[
    Maximale Geräteanzahl pro Partition
  ]

  #v(h(10pt))

  // Geräteboxen
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: device-gap,
    align: top,

    limit-box(
      [1],
      [Leader],
      [Pro Partition],
      color-leader,
      angular: true,
    ),

    limit-box(
      [32],
      [Mesh Extender],
      [Pro Partition (Inklusive Leader)],
      color-extender,
      angular: true,
    ),

    limit-box(
      [511],
      [End Devices],
      [Pro Mesh Extender],
      color-end-device,
    ),
  )

  #v(section-gap)

  // Dynamische Rollenverteilung
  #block(
    width: 100%,
    fill: color-box,
    radius: 6pt,
    inset: (x: 16pt, y: h(12pt)),
    breakable: false,
  )[
    #text(size: s(18pt), weight: "bold")[
      Dynamische Anpassung der Mesh Extender
    ]

    #v(h(10pt))

    // Skalenüberschrift
    #grid(
      columns: (16fr, 7fr, 9fr),
      gutter: 0pt,

      [],

      [
        #align(center)[
          #text(
            size: s(13pt),
            weight: "bold",
            fill: color-target,
          )[Zielbereich: 16–23]
        ]
      ],

      [],
    )

    #v(h(5pt))

    // Farbige Skala
    #grid(
      columns: (16fr, 7fr, 9fr),
      gutter: 0pt,

      rect(
        width: 100%,
        height: h(16pt),
        fill: color-upgrade,
        stroke: none,
      ),

      rect(
        width: 100%,
        height: h(16pt),
        fill: color-target,
        stroke: none,
      ),

      rect(
        width: 100%,
        height: h(16pt),
        fill: color-downgrade,
        stroke: none,
      ),
    )

    #v(h(4pt))

    // Zahlen unter der Skala
    #block(width: 100%, height: h(16pt))[
      #layout(size => {
        let w = size.width

        for n in (0, 16, 23, 32) {
          let x = w * n / 32

          place(top + left, dx: x - 10pt)[
            #block(width: 20pt)[
              #align(center)[
                #text(size: s(12pt))[#n]
              ]
            ]
          ]
        }
      })
    ]

    #v(h(4pt))

    // Beschreibung der Bereiche
    #grid(
      columns: (16fr, 7fr, 9fr),
      gutter: 0pt,

      [
        #align(center)[
          #text(size: s(13pt))[ECD-Upgrades]
        ]
      ],

      [],

      [
        #align(center)[
          #text(size: s(13pt))[Mögliche Downgrades]
        ]
      ],
    )
  ]

  #v(section-gap)

  // Kernaussage
  #block(
    width: 100%,
    fill: color-summary,
    radius: 6pt,
    inset: (x: 12pt, y: h(10pt)),
    breakable: false,
  )[
    #align(center)[
      #text(size: s(16pt), fill: white)[
        Die Gerätelimits gelten für jede
        Partition unabhängig.
      ]
    ]
  ]
]