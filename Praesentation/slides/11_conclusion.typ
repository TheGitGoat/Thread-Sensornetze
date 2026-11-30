#import "../config.typ": writer_lotte

= Fazit

== Stärken und Grenzen von Thread #writer_lotte

#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,

  [
    *Stärken*

    - IPv6-basierte Kommunikation
    - Energieeffiziente Endgeräte
    - Selbstorganisierendes Mesh-Netzwerk
    - Standardisierte Funktechnik
    - Integrierte Sicherheitsmechanismen
  ],

  [
    *Grenzen*

    - Geringe Datenrate
    - Begrenzte Funkreichweite pro Hop
    - Latenz bei schlafenden Geräten
    - Begrenzte Anzahl aktiver Mesh Extender
    - Zusätzliche Border Router für externe IP-Netze
  ],
)

#v(1em)

#block(
  fill: rgb("#f5f7f7"),
  radius: 6pt,
  inset: 12pt,
)[
  *Einordnung:*

  Thread eignet sich besonders für kleine,
  energieeffiziente Datenübertragungen in
  vernetzten IoT-Systemen.
]

#v(1fr)
#text(size: 9pt, fill: gray)[
  Quellen: @openthread-primer;
  @threadgroup-overview
]

== Erkenntnisse aus der praktischen Umsetzung #writer_lotte

- Einfacher Netzwerkaufbau
- Selbstorganisiernede Netzwerkstruktur
- Effiziente Datenübertragung
- Energieeffizienz
- Dynamisches Routing

#v(1em)

#block(
  fill: rgb("#fff3e5"),
  radius: 6pt,
  inset: 12pt,
)[  

  Thread macht komplexe Netzwerkorganisation für IoT-Geräte weitgehend automatisch – bei gleichzeitig effizienter Kommunikation.
]

== Zusammenfassung und Diskussion #writer_lotte

#align(center)[
  #text(size: 26pt, weight: "bold")[
    Thread verbindet IPv6 mit
    energieeffizienter Mesh-Kommunikation.
  ]



  #v(2em)

  #text(size: 24pt, weight: "bold")[
    Vielen Dank!
  ]

  #v(0.5em)

  Fragen und Diskussion
]
