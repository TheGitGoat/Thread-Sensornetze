#import "../config.typ": writer_jan
= OpenThread
// Jan
// Quellen: ot-home, ot-platforms, ot-coprocessor, ot-border-router, ot-cli
// Eigene schematische Darstellungen.

#let ot-blue = rgb("#2d579c")
#let ot-cyan = rgb("#00a9ce")
#let ot-pale = rgb("#e5eff4")
#let ot-dark = rgb("#23373b")
#let ot-orange = rgb("#eb811b")

#let ot-panel(body, fill: ot-pale, fg: ot-dark, pad: 10pt, ht: auto) = block(
  width: 100%, height: ht, fill: fill, radius: 6pt,
  inset: (x: 12pt, y: pad), spacing: 0pt, breakable: false,
)[#set text(fill: fg); #body]

#let ot-tile(body, fill: ot-blue, ht: 32pt) = block(
  width: 100%, height: ht, fill: fill, radius: 5pt,
  spacing: 0pt, breakable: false,
)[#align(center + horizon)[#text(size: 16pt, fill: white, weight: "bold")[#body]]]

#let ot-banner(body, pad: 9pt) = ot-panel(align(center, body), fill: ot-blue, fg: white, pad: pad)

#let ot-setup(body) = {
  set text(size: 18pt, fill: ot-dark)
  set par(leading: 0.45em, spacing: 0.5em)
  set list(spacing: 5pt)
  set block(spacing: 0pt)
  body
}

== Was ist OpenThread?
#{
  let height-factor = 1.0
  let sh(x) = x * height-factor
  ot-setup([
    #grid(columns: (1fr, 1fr), gutter: 14pt, align: top,
      ot-panel([
        #text(size: 25pt, weight: "bold")[Thread]
        #v(sh(8pt))
        *Netzwerkspezifikation*
        #v(sh(6pt))
        - Entwickelt durch die Thread Group
        - Definiert Protokolle und Geräteverhalten
        - Herstellerübergreifende Interoperabilität
      ], ht: sh(158pt), pad: sh(12pt)),
      ot-panel([
        #text(size: 25pt, weight: "bold")[OpenThread]
        #v(sh(8pt))
        *Softwareimplementierung*
        #v(sh(6pt))
        - Von Google als Open Source veröffentlicht
        - Implementiert den Thread-Standard
        - Auf verschiedene Plattformen portierbar
      ], ht: sh(158pt), pad: sh(12pt)),
    )
    #v(sh(12pt))
    #grid(columns: (1fr, 1fr, 1fr), gutter: 12pt,
      ot-tile([C/C++], ht: sh(40pt)),
      ot-tile([Geringer Speicherbedarf], ht: sh(40pt)),
      ot-tile([Thread Certified], ht: sh(40pt)),
    )
    #v(sh(12pt))
    #ot-banner([Thread definiert das Verhalten – OpenThread setzt es in Software um.], pad: sh(9pt))
  ])
}

== Funktionsumfang und Softwarearchitektur
#{
  let height-factor = 1.0
  let sh(x) = x * height-factor
  ot-setup([
    #ot-tile([IoT-Anwendung / CLI / API], fill: ot-dark, ht: sh(33pt))
    #v(sh(5pt))
    #ot-panel([
      #align(center)[*OpenThread*]
      #v(sh(6pt))
      #grid(columns: (1fr, 1fr), gutter: 12pt,
        ot-panel([
          *Thread-Protokollstack*
          #v(sh(5pt))
          - IPv6 und 6LoWPAN
          - MLE und Mesh Routing
          - IEEE 802.15.4 MAC und Sicherheit
        ], fill: ot-blue, fg: white, ht: sh(108pt), pad: sh(8pt)),
        ot-panel([
          *Anwendungsdienste*
          #v(sh(5pt))
          - UDP-Sockets und CoAP
          - DHCPv6 und DNSv6
          - IPv6-Konfiguration und Datenschnittstellen
        ], fill: ot-blue, fg: white, ht: sh(108pt), pad: sh(8pt)),
      )
      #v(sh(7pt))
      #ot-tile([Platform Abstraction Layer (PAL)], fill: ot-orange, ht: sh(32pt))
    ], pad: sh(8pt))
    #v(sh(5pt))
    #grid(columns: (1fr, 1fr, 1fr), gutter: 12pt,
      ot-tile([Funkhardware], fill: ot-dark, ht: sh(30pt)),
      ot-tile([Timer], fill: ot-dark, ht: sh(30pt)),
      ot-tile([Speicher], fill: ot-dark, ht: sh(30pt)),
    )
    #v(sh(10pt))
    #ot-banner([Die Plattformabstraktion trennt Protokollfunktionen von hardwarespezifischen Funktionen.], pad: sh(8pt))
  ])
}

== Hardware- und Plattformvarianten
#{
  let height-factor = 1.0
  let sh(x) = x * height-factor
  let layer(body, fill: ot-blue) = ot-tile(body, fill: fill, ht: sh(30pt))
  let spinel = align(center, text(size: 13pt)[Spinel ↕])
  ot-setup([
    #grid(columns: (1fr, 1fr, 1fr), gutter: 12pt, align: top,
      [#align(center)[*SoC* #linebreak() #text(size: 13pt)[System-on-Chip]]
       #v(sh(6pt))
       #ot-panel([
         #align(center)[#text(size: 14pt, weight: "bold")[Ein Chip]]
         #v(sh(5pt))
         #layer([Anwendung], fill: ot-dark)
         #v(sh(4pt))
         #layer([Thread-Stack])
         #v(sh(4pt))
         #layer([Funk / MAC], fill: ot-cyan)
       ], ht: sh(170pt), pad: sh(8pt))
      ],
      [#align(center)[*NCP* #linebreak() #text(size: 13pt)[Network Co-Processor]]
       #v(sh(6pt))
       #ot-panel([#layer([Host: Anwendung], fill: ot-dark)], pad: sh(5pt))
       #spinel
       #ot-panel([
         #layer([Thread-Stack])
         #v(sh(4pt))
         #layer([Funk / MAC], fill: ot-cyan)
       ], pad: sh(5pt))
      ],
      [#align(center)[*RCP* #linebreak() #text(size: 13pt)[Radio Co-Processor]]
       #v(sh(6pt))
       #ot-panel([
         #layer([Host: Anwendung], fill: ot-dark)
         #v(sh(4pt))
         #layer([Thread-Stack])
       ], pad: sh(5pt))
       #spinel
       #ot-panel([#layer([Funk / Sub-MAC], fill: ot-cyan)], pad: sh(5pt))
      ],
    )
    #v(sh(10pt))
    #grid(columns: (1fr, 1fr, 1fr), gutter: 12pt,
      ot-panel([*Kompakte Integration* #linebreak() Beispiel: Sensor], ht: sh(62pt), pad: sh(8pt)),
      ot-panel([*Host kann schlafen* #linebreak() Netzwerk bleibt aktiv], ht: sh(62pt), pad: sh(8pt)),
      ot-panel([*Mehr Host-Ressourcen* #linebreak() Beispiel: OTBR], ht: sh(62pt), pad: sh(8pt)),
== Was ist OpenThread? #writer_jan

#block(
  fill: rgb("#f5f7f7"),
  radius: 6pt,
  inset: 14pt,
)[
  #text(size: 21pt, weight: "bold")[
    OpenThread ist eine Open-Source-Implementierung
    des Thread-Netzwerkprotokolls.
  ]
]

#v(1em)

- Ursprünglich von Google veröffentlicht
- Implementiert zentrale Thread-Protokollfunktionen
- Plattformübergreifend auf verschiedenen Geräten nutzbar
- Programmierschnittstellen und Kommandozeilenwerkzeuge
- Grundlage für Entwicklung und Experimente

#v(0.8em)

#text(fill: rgb("#eb811b"), weight: "bold")[
  Thread = Protokollstandard

  OpenThread = Softwareimplementierung
]

#v(1fr)
#text(size: 9pt, fill: gray)[
  Quelle: OpenThread – openthread.io
]


== OpenThread: Software und Hardware #writer_jan

#align(center)[
  #block(width: 80%)[
    #table(
      columns: (1fr,),
      stroke: 1pt + white,
      inset: 12pt,

      table.cell(fill: rgb("#e5eff4"))[
        #align(center)[*Anwendung / Steuerungssoftware*]
      ],

      table.cell(fill: rgb("#fce9d8"))[
        #align(center)[*OpenThread-Protokollstack*]
      ],

      table.cell(fill: rgb("#fce9d8"))[
        #align(center)[*Platform Abstraction Layer (PAL)*]
      ],

      table.cell(fill: rgb("#23373b"))[
        #align(center)[
          #text(fill: white)[
            *Hardware / IEEE 802.15.4-Funkchip*
          ]
        ]
      ],
    )
  ])
}

== OpenThread in der Praxis
#{
  let height-factor = 1.0
  let sh(x) = x * height-factor
  ot-setup([
    #ot-tile([OpenThread – gemeinsame Implementierung], fill: ot-dark, ht: sh(44pt))
    #v(sh(10pt))
    #grid(columns: (1fr, 1fr, 1fr), gutter: 12pt, align: top,
      ot-panel([
        #ot-tile([OpenThread CLI], ht: sh(36pt))
        #v(sh(8pt))
        - Netzwerk aufbauen und konfigurieren
        - Status und Verbindungen untersuchen
        - IPv6-Kommunikation testen
      ], ht: sh(174pt), pad: sh(10pt)),
      ot-panel([
        #ot-tile([OpenThread API], ht: sh(36pt))
        #v(sh(8pt))
        - Eigene IoT-Anwendungen entwickeln
        - Netzwerkfunktionen aus Software aufrufen
        - Daten senden und empfangen
      ], ht: sh(174pt), pad: sh(10pt)),
      ot-panel([
        #ot-tile([Border Router (OTBR)], ht: sh(36pt))
        #v(sh(8pt))
        - Thread mit anderen IP-Netzen verbinden
        - Anbindung über WLAN oder Ethernet
        - Administration über Host-System
      ], ht: sh(174pt), pad: sh(10pt)),
    )
    #v(sh(12pt))
    #ot-banner([CLI und Border Router bilden die Grundlage für die folgenden praktischen Untersuchungen.], pad: sh(9pt))
  ])
}
