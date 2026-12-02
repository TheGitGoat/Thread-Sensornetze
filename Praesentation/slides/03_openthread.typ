#import "../config.typ": writer_jan, write_slide_time

= OpenThread
// Jan
// Quellen: https://openthread.io/
// https://openthread.io/platforms
// https://openthread.io/platforms/co-processor
// https://openthread.io/guides/porting

// ============================================================
// KONFIGURATION — ALLE LAYOUTPARAMETER HIER ÄNDERN
// ============================================================

// Farben (für alle drei Folien)
#let ot-blue = rgb("#2d579c")    // Stack und Merksätze
#let ot-cyan = rgb("#00a9ce")    // Funk / MAC
#let ot-pale = rgb("#e5eff4")    // Erklärungsboxen
#let ot-dark = rgb("#23373b")    // Anwendung und Text
#let ot-orange = rgb("#eb811b")  // PAL
#let ot-radius = 6pt
#let ot-font = 18pt

// FOLIE 1 — Was ist OpenThread?
#let f1-height = 1.0             // Vertikale Größen und Abstände
#let f1-gap = 14pt               // Abstand zwischen Vergleichsboxen
#let f1-card-height = 190pt      // Höhe der beiden hellblauen Boxen
#let f1-card-pad = 16pt          // Vertikaler Innenabstand
#let f1-heading-size = 28pt      // Thread / OpenThread
#let f1-body-size = 18pt         // Stichpunkte
#let f1-list-gap = 8pt           // Abstand zwischen Stichpunkten
#let f1-title-gap = 8pt          // Abstand nach der großen Überschrift
#let f1-subtitle-gap = 10pt      // Abstand vor den Stichpunkten
#let f1-banner-gap = 16pt        // Abstand zur dunkelblauen Box
#let f1-banner-pad = 14pt        // Innenabstand der dunkelblauen Box
#let f1-banner-title = 20pt
#let f1-banner-body = 18pt

// FOLIE 2 — Softwarearchitektur
#let f2-height = 1.0             // Vertikale Größen und Abstände
#let f2-columns = (55%, 42.5%)  // Diagramm links / Text rechts
#let f2-column-gap = 2.5%        // Abstand zwischen beiden Spalten
#let f2-arrow-height = 18pt      // Höhe der Verbindungspfeile
#let f2-arrow-size = 18pt
#let f2-diagram-pad = 9pt        // Innenabstand der farbigen Ebenen
#let f2-diagram-title = 19pt     // Überschriften im Diagramm
#let f2-diagram-subtitle = 14pt   // Untertitel im Diagramm
#let f2-diagram-text-gap = 3pt   // Abstand zwischen Titel und Untertitel
#let f2-protocol-height = 27pt   // Höhe der weißen Protokollboxen
#let f2-protocol-size = 14pt
#let f2-protocol-gap = 5pt       // Abstand zwischen Protokollboxen
#let f2-hardware-height = 34pt   // Höhe der drei unteren Hardwareboxen
#let f2-hardware-size = 14pt
#let f2-info-height = 148pt       // Höhe JE EINER rechten Textbox
#let f2-info-gap = 12pt           // Abstand zwischen rechten Textboxen
#let f2-info-pad = 12pt           // Innenabstand der rechten Boxen
#let f2-info-title = 19pt         // Überschriften rechts
#let f2-info-body = 16pt          // Fließtext rechts
#let f2-info-title-gap = 8pt       // Abstand Titel / Text

// FOLIE 3 — Hardwarevarianten
#let f3-height = 0.95             // Vertikale Größen und Abstände
#let f3-column-gap = 12pt        // Horizontaler Abstand SoC / NCP / RCP
#let f3-card-pad = 10pt          // Innenabstand der hellblauen Karten
#let f3-title-height = 42pt       // Bereich für Kürzel und Langform
#let f3-title-size = 25pt
#let f3-subtitle-size = 13pt
#let f3-title-gap = 2pt          // Abstand Kürzel / Langform
#let f3-section-gap = 7pt        // Abstand Titel / Diagramm / Erklärung
#let f3-diagram-height = 164pt    // Einheitlicher Diagrammbereich
#let f3-layer-height = 25pt       // Höhe einer farbigen Ebene
#let f3-layer-gap = 4pt           // Abstand zwischen farbigen Ebenen
#let f3-layer-size = 14pt
#let f3-processor-pad = 6pt       // Innenabstand weißer Prozessorboxen
#let f3-processor-label = 12pt    // Host / Coprozessor / Ein Chip
#let f3-processor-label-gap = 4pt
#let f3-spinel-height = 20pt      // Platz für Spinel-Verbindung
#let f3-spinel-size = 13pt
#let f3-explanation-height = 62pt // Einheitlicher Bereich für Vorteile
#let f3-explanation-title = 16pt
#let f3-explanation-body = 14pt
#let f3-explanation-gap = 5pt
#let f3-banner-gap = 10pt
#let f3-banner-pad = 8pt
#let f3-banner-size = 16pt

// ============================================================
// HILFSFUNKTIONEN — normalerweise nicht ändern
// ============================================================

#let ot-panel(body, fill: ot-pale, fg: ot-dark, pad: 12pt, ht: auto, xpad: 12pt) = block(
  width: 100%, height: ht, fill: fill, radius: ot-radius,
  inset: (x: xpad, y: pad), spacing: 0pt, breakable: false,
)[
  #set text(fill: fg)
  #body
]

#let ot-setup(body) = {
  set text(size: ot-font, fill: ot-dark)
  set par(leading: 0.45em, spacing: 0.45em, justify: false)
  set block(spacing: 0pt)
  body
}

// ============================================================
// FOLIE 1
// ============================================================

== Was ist OpenThread? 

#{
  let sh(x) = x * f1-height
  let comparison(title, subtitle, items) = ot-panel([
    #set text(size: f1-body-size)
    #set list(spacing: sh(f1-list-gap), tight: true)
    #text(size: f1-heading-size, weight: "bold", fill: ot-blue)[#title]
    #v(sh(f1-title-gap))
    #text(weight: "bold")[#subtitle]
    #v(sh(f1-subtitle-gap))
    #items
  ], ht: sh(f1-card-height), pad: sh(f1-card-pad))

  ot-setup([
    #grid(columns: (1fr, 1fr), gutter: f1-gap, align: top,
      comparison([Thread], [Netzwerkspezifikation], [
        - Definiert Netzwerkprotokolle
        - Spezifiziert Geräteverhalten
        - Herstellerübergreifende Kommunikation
        - Unabhängig von der Implementierung
      ]),
      comparison([OpenThread], [Softwareimplementierung], [
        - Implementiert die Thread-Spezifikation
        - Von Google veröffentlicht
        - Open Source (C/C++)
        - Portierbar auf verschiedene Plattformen
      ]),
    )
    #v(sh(f1-banner-gap))
    #ot-panel([
      #text(size: f1-banner-title, weight: "bold")[Warum OpenThread verwenden?]
      #v(sh(f1-title-gap))
      #text(size: f1-banner-body)[Ein bereits entwickelter und getesteter Netzwerkstack reduziert den Entwicklungsaufwand und ermöglicht die Konzentration auf die eigentliche IoT-Anwendung.]
    ], fill: ot-blue, fg: white, pad: sh(f1-banner-pad))
  ])
}

// ============================================================
// FOLIE 2
// ============================================================

== OpenThread: Softwarearchitektur 

#{
  let sh(x) = x * f2-height
  let connection() = block(width: 100%, height: sh(f2-arrow-height), spacing: 3.75pt)[
    #align(center + horizon)[#text(size: f2-arrow-size)[↕]]
  ]
  let protocol(body) = block(width: 100%, height: sh(f2-protocol-height), fill: white, radius: 4pt, spacing: 0pt)[
    #align(center + horizon)[#text(size: f2-protocol-size, fill: ot-dark)[#body]]
  ]
  let hardware(body) = block(width: 100%, height: sh(f2-hardware-height), fill: ot-pale, radius: 5pt, spacing: 0pt)[
    #align(center + horizon)[#text(size: f2-hardware-size)[#body]]
  ]
  let info(title, body) = ot-panel([
    #align(top + left)[
      #set text(size: f2-info-body)
      #text(size: f2-info-title, weight: "bold")[#title]
      #v(sh(f2-info-title-gap))
      #body
    ]
  ], ht: sh(f2-info-height), pad: sh(f2-info-pad))

  ot-setup([
    #grid(columns: f2-columns, gutter: f2-column-gap, align: horizon + left,
      [
        #ot-panel(align(center)[
          #text(size: f2-diagram-title, weight: "bold")[Anwendung / CLI]
          #v(sh(f2-diagram-text-gap))
          #text(size: f2-diagram-subtitle)[Zugriff über die OpenThread-API]
        ], fill: ot-dark, fg: white, pad: sh(f2-diagram-pad))
        #connection()
        #ot-panel([
          #align(center)[#text(size: f2-diagram-title, weight: "bold")[OpenThread-Protokollstack]]
          #v(sh(f2-protocol-gap))
          #grid(columns: (1fr, 1fr), column-gutter: f2-protocol-gap, row-gutter: sh(f2-protocol-gap),
            protocol([IPv6 / 6LoWPAN]), protocol([Mesh Routing / MLE]),
            protocol([MAC-Schicht]), protocol([Sicherheit]),
          )
        ], fill: ot-blue, fg: white, pad: sh(f2-diagram-pad))
        #connection()
        #ot-panel(align(center)[
          #text(size: f2-diagram-title, weight: "bold")[Platform Abstraction Layer (PAL)]
          #v(sh(f2-diagram-text-gap))
          #text(size: f2-diagram-subtitle)[Einheitliche Hardwareschnittstellen]
        ], fill: ot-orange, pad: sh(f2-diagram-pad))
        #connection()
        #grid(columns: (1fr, 1fr, 1fr), gutter: f2-protocol-gap,
          hardware([Funkhardware]), hardware([Timer]), hardware([Persistenter Speicher]),
        )
      ],
      [
        #info([Anwendungsentwicklung], [Die Anwendung nutzt fertige Netzwerkfunktionen über die OpenThread-API. 
        
        Die Netzwerkprotokolle müssen nicht selbst implementiert werden.])
        #v(sh(f2-info-gap))
        #info([Portierbarkeit], [Die PAL kapselt plattformspezifische Funktionen. 
        
        Der Protokollstack bleibt weitgehend unverändert.])
      ],
    )
  ])
}

// ============================================================
// FOLIE 3
// ============================================================

== OpenThread: Hardwarevarianten 

#{
  let sh(x) = x * f3-height
  let layer(body, color) = block(width: 100%, height: sh(f3-layer-height), fill: color, radius: 4pt, spacing: 0pt)[
    #align(center + horizon)[#text(size: f3-layer-size, fill: white)[#body]]
  ]
  let processor(name, layers) = block(width: 100%, fill: white, radius: 5pt, inset: sh(f3-processor-pad), spacing: 0pt)[
    #align(center)[#text(size: f3-processor-label, weight: "bold")[#name]]
    #v(sh(f3-processor-label-gap))
    #grid(columns: (1fr,), row-gutter: sh(f3-layer-gap), ..layers)
  ]
  let spinel() = block(width: 100%, height: sh(f3-spinel-height), spacing: 0pt)[
    #align(center + horizon)[#text(size: f3-spinel-size)[↕ Spinel]]
  ]
  let app = layer([Anwendung], ot-dark)
  let stack = layer([Thread-Stack], ot-blue)
  let radio = layer([Funkhardware], ot-cyan)
  let subradio = layer([Funk / Sub-MAC], ot-cyan)

  // Einheitliche Teilbereiche erzeugen gleiche Außenhöhen.
  let card(name, subtitle, diagram, advantage, explanation) = ot-panel([
    #block(width: 100%, height: sh(f3-title-height), spacing: 0pt)[
      #align(center + top)[
        #text(size: f3-title-size, weight: "bold", fill: ot-blue)[#name]
        #v(sh(f3-title-gap))
        #text(size: f3-subtitle-size)[#subtitle]
      ]
    ]
    #v(sh(f3-section-gap))
    #block(width: 100%, height: sh(f3-diagram-height), spacing: 0pt)[
      #align(top)[#diagram]
    ]
    #v(sh(f3-section-gap))
    #block(width: 100%, height: sh(f3-explanation-height), spacing: 0pt)[
      #align(top + left)[
        #text(size: f3-explanation-title, weight: "bold")[#advantage]
        #v(sh(f3-explanation-gap))
        #text(size: f3-explanation-body)[#explanation]
      ]
    ]
  ], pad: sh(f3-card-pad), xpad: f3-card-pad)

  ot-setup([
    #grid(columns: (1fr, 1fr, 1fr), gutter: f3-column-gap, align: top,
      card([SoC], [System-on-Chip], [
        #processor([Mikrocontroller mit Funkmodul], (app, stack, radio))
      ], [Kompakte Integration], [Eigenständiges Gerät. Geeignet für Sensoren und Aktoren.]),
      card([NCP], [Network Co-Processor], [
        #processor([Hostprozessor], (app,))
        #spinel()
        #processor([Coprozessor], (stack, radio))
      ], [Entlastung des Hosts], [Eigenständige Netzwerkverarbeitung auf dem Coprozessor.]),
      card([RCP], [Radio Co-Processor], [
        #processor([Hostprozessor], (app, stack))
        #spinel()
        #processor([Coprozessor], (subradio,))
      ], [Leistungsfähiger Host], [Mehr Ressourcen für den Stack. Typisch für Border Router.]),
    )
    #v(sh(f3-banner-gap))
    #ot-panel(align(center)[#text(size: f3-banner-size)[Die Architekturen unterscheiden sich darin, auf welchem Prozessor die Netzwerkverarbeitung stattfindet. 
    
    Die Aufgabenverteilung zwischen Host und Coprozessor richtet sich nach dem Einsatzzweck.]], fill: ot-blue, fg: white, pad: sh(f3-banner-pad))
  ])
}
