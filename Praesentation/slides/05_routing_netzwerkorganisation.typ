#import "../config.typ": writer_jan

// ==================================================
// KONFIGURATION – alle Layoutparameter am Dateianfang
// ==================================================
#let rt-blue = rgb("#2d579c")
#let rt-pale = rgb("#e5eff4")
#let rt-dark = rgb("#23373b")
#let rt-orange = rgb("#eb811b")
#let rt-muted = rgb("#85969e")
#let rt-body = 17pt
#let rt-heading = 19pt
#let rt-banner-size = 16pt
#let rt-radius = 6pt
#let rt-leading = 0.55em
#let rt-par-spacing = 0.55em

// Folie 1 – Routingbeispiel
#let r1-height = 1.0       // vertikale Abstände skalieren
#let r1-columns = (1fr, 1fr) // Diagramm / Erklärung
#let r1-gap = 14pt         // Abstand der Spalten
#let r1-pad = 12pt         // Innenabstand der Boxen
#let r1-diagram-height = 135pt // Höhe der SVG-Abbildung
#let r1-diagram-width = 100% // Maximale Breite der SVG-Abbildung
#let r1-section-gap = 12pt // Abstand zum Fazit

// Folie 2 – MLE
#let r2-height = 1.0
#let r2-gap = 14pt         // Abstand der beiden Boxen
#let r2-pad = 16pt         // Innenabstand der Boxen
#let r2-title-gap = 10pt   // Abstand nach Überschrift
#let r2-list-gap = 8pt     // Abstand zwischen Stichpunkten
#let r2-section-gap = 14pt // Abstand zum Fazit

// Folie 3 – Vergleich
#let r3-height = 1.0
#let r3-columns = (1fr, 1.4fr, 1.4fr)
#let r3-cell-pad = 10pt    // vertikaler Tabellen-Innenabstand
#let r3-table-size = 16pt  // Schriftgröße in der Tabelle
#let r3-section-gap = 14pt // Abstand zum Fazit

// ==================================================
// HILFSFUNKTIONEN
// ==================================================
#let rt-panel(body, pad: 12pt, fill: rt-pale, fg: rt-dark) = block(
  width: 100%, fill: fill, radius: rt-radius,
  inset: (x: 12pt, y: pad), spacing: 0pt,
  breakable: false,
)[#set text(fill: fg); #body]

#let rt-banner(body, pad: 8pt) = rt-panel(
  align(center, text(size: rt-banner-size, body)),
  fill: rt-blue, fg: white, pad: pad,
)

#let rt-setup(body) = {
  set text(size: rt-body, fill: rt-dark)
  set par(leading: rt-leading, spacing: rt-par-spacing)
  set block(spacing: 0pt)
  body
}

= Routing in Thread

== Wie funktioniert Thread-Routing? #writer_jan

#{
  let sh(x) = x * r1-height
  rt-setup([
    #grid(columns: r1-columns, gutter: r1-gap, align: horizon + left,
      rt-panel([
        #text(size: rt-heading, weight: "bold")[Beispiel: A sendet an D]
        #v(sh(8pt))
        #align(center)[
          #image("../images/05_Routing_Pfade.svg",
            width: r1-diagram-width,
            height: sh(r1-diagram-height),
            fit: "contain",
          )
        ]
        #v(sh(8pt))
        #text(fill: rt-orange, weight: "bold")[A → B → D: Kosten 2]
        #v(sh(4pt))
        A → C → D: Kosten 5
        #v(sh(4pt))
        #text(size: 12pt)[Eigene schematische Darstellung; beispielhafte Link Costs.]
      ], pad: sh(r1-pad)),
      rt-panel([
        #text(size: rt-heading, weight: "bold")[Distance-Vector-Routing]
        #v(sh(10pt))
        Router tauschen regelmäßig Informationen über erreichbare Router und deren Pfadkosten aus.
        #v(sh(8pt))
        Die Kosten einer Route ergeben sich aus der Summe der Link Costs.
        #v(sh(8pt))
        *Next Hop:* A wählt B, da dieser Pfad günstiger ist.
      ], pad: sh(r1-pad)),
    )
    #v(sh(r1-section-gap))
    #rt-banner([Routinginformationen werden proaktiv gepflegt – auch ohne laufenden Nutzdatenverkehr.])
  ])
}

== Mesh Link Establishment (MLE) #writer_jan

#{
  let sh(x) = x * r2-height
  let mle-box(title, items) = rt-panel([
    #text(size: rt-heading, weight: "bold")[#title]
    #v(sh(r2-title-gap))
    #list(spacing: sh(r2-list-gap), tight: true, ..items)
  ], pad: sh(r2-pad))
  rt-setup([
    #grid(columns: (1fr, 1fr), gutter: r2-gap, align: top,
      mle-box([Verbindungsverwaltung], (
        [Nachbarn entdecken],
        [Funkverbindungen bewerten],
        [Parent-Child-Verbindungen aufbauen],
        [Verbindungsparameter aushandeln],
      )),
      mle-box([Netzwerkinformationen], (
        [Leader- und Partitionsdaten verbreiten],
        [Network Data austauschen],
        [Link- und Pfadkosten verbreiten],
        [Routinginformationen aktualisieren],
      )),
    )
    #v(sh(r2-section-gap))
    #rt-banner([MLE organisiert die Verbindungen und liefert Informationen für das Routing im Mesh.])
  ])
}

== Vergleich: Thread-Routing und RPL #writer_jan

#{
  let sh(x) = x * r3-height
  rt-setup([
    #set text(size: r3-table-size)
    #table(
      columns: r3-columns,
      stroke: 0.6pt + white,
      inset: (x: 10pt, y: sh(r3-cell-pad)),
      align: left + horizon,
      fill: (x, y) => if y == 0 { rt-blue } else { rt-pale },
      table.header(
        text(fill: white, weight: "bold")[Eigenschaft],
        text(fill: white, weight: "bold")[Thread],
        text(fill: white, weight: "bold")[RPL],
      ),
      [*Routingprinzip*], [Proaktives Distance-Vector-Routing], [DODAG mit Rank und Root],
      [*Topologie*], [Router-Mesh mit End Devices], [Gerichteter azyklischer Graph],
      [*Pfadbewertung*], [Link Quality und additive Pfadkosten], [Objective Function und Routingmetriken],
      [*Verkehr*], [Router-zu-Router im Mesh], [Vor allem Verkehr zum / vom Root; auch Peer-to-Peer],
    )
    #v(sh(r3-section-gap))
    #rt-banner([Thread verwendet kein RPL als internes Routingprotokoll.])
  ])
}

// Quellen für Literaturverzeichnis:
// https://openthread.io/guides/thread-primer/network-discovery
// https://docs.silabs.com/openthread/latest/thread-fundamentals/05-routing-and-network-connectivity
// https://www.rfc-editor.org/rfc/rfc6550.html
