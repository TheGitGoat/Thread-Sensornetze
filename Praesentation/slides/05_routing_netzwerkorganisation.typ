#import "../config.typ": writer_jan, write_slide_time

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
#let rt-banner-pad = 8pt
#let rt-radius = 6pt
#let rt-leading = 0.55em
#let rt-par-spacing = 0.55em
#let rt-pad-x = 12pt // horizontaler Innenabstand aller Panels

// Folie 1 – Routingbeispiel
#let r1-height = 1.4       // vertikale Abstände skalieren
#let r1-columns = (1fr, 1fr) // Diagramm / Erklärung
#let r1-gap = 14pt         // Abstand der Spalten
#let r1-pad = 12pt         // vertikaler Innenabstand der Boxen
#let r1-diagram-height = 135pt // Höhe der SVG-Abbildung
#let r1-diagram-width = 100% // Maximale Breite der SVG-Abbildung
#let r1-title-gap = 8pt    // Abstand nach Überschriften
#let r1-text-gap = 6pt     // Abstand zwischen Textabschnitten
#let r1-route-gap = 4pt    // Abstand zwischen Routen / Bildhinweis
#let r1-caption-size = 12pt // Schriftgröße Bildhinweis
#let r1-table-size = 14pt  // Schriftgröße der Routingtabelle
#let r1-table-pad-x = 7pt  // horizontaler Tabellen-Innenabstand
#let r1-table-pad-y = 4pt  // vertikaler Tabellen-Innenabstand
#let r1-table-columns = (1fr, 1.3fr, 1fr)
#let r1-section-gap = 12pt // Abstand zum Fazit

// Folie 2 – MLE
#let r2-height = 2.0
#let r2-columns = (1fr, 1fr)
#let r2-gap = 14pt         // Abstand der beiden Boxen
#let r2-pad = 12pt         // vertikaler Innenabstand der Aufgabenboxen
#let r2-intro-pad = 9pt    // Innenabstand der Definitionsbox
#let r2-intro-gap = 10pt   // Abstand zwischen Definition und Aufgabenboxen
#let r2-intro-title-gap = 4pt // Abstand nach Definitionsüberschrift
#let r2-title-gap = 8pt    // Abstand nach Überschrift der Aufgabenboxen
#let r2-list-gap = 5pt     // Abstand zwischen Stichpunkten
#let r2-section-gap = 12pt // Abstand zum Fazit

// Folie 3 – Vergleich
#let r3-height = 2.0
#let r3-columns = (1.05fr, 1.5fr, 1.5fr)
#let r3-cell-pad = 5pt     // vertikaler Tabellen-Innenabstand
#let r3-cell-pad-x = 9pt   // horizontaler Tabellen-Innenabstand
#let r3-table-size = 15pt  // Schriftgröße in der Tabelle
#let r3-table-leading = 0.35em // Zeilenabstand in Tabellenzellen
#let r3-intro-title-size = 17pt // RPL-Langform
#let r3-intro-size = 15pt  // Schriftgröße RPL-Definition
#let r3-intro-title-gap = 3pt // Abstand zwischen Langform und Definition
#let r3-intro-gap = 9pt    // Abstand zwischen Definition und Tabelle
#let r3-section-gap = 10pt // Abstand zum Fazit

// ==================================================
// HILFSFUNKTIONEN
// ==================================================
#let rt-panel(body, pad: 12pt, fill: rt-pale, fg: rt-dark) = block(
  width: 100%, fill: fill, radius: rt-radius,
  inset: (x: rt-pad-x, y: pad), spacing: 0pt,
  breakable: false,
)[#set text(fill: fg); #body]

#let rt-banner(body, pad: rt-banner-pad) = rt-panel(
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

== Wie funktioniert Thread-Routing?

#{
  let sh(x) = x * r1-height
  rt-setup([
    #grid(columns: r1-columns, gutter: r1-gap, align: horizon + left,
      rt-panel([
        #text(size: rt-heading, weight: "bold")[Beispiel: A sendet an D]
        #v(sh(r1-title-gap))
        #align(center)[
          #image("../images/05_Routing_Pfade.svg",
            width: r1-diagram-width,
            height: sh(r1-diagram-height),
            fit: "contain",
          )
        ]
        #v(sh(r1-title-gap))
        #text(fill: rt-orange, weight: "bold")[A → B → D: Kosten = 2]
        #v(sh(r1-route-gap))
        A → C → D: Kosten = 5
        #v(sh(r1-route-gap))

      ], pad: sh(r1-pad)),
      rt-panel([
        #text(size: rt-heading, weight: "bold")[Distance-Vector-Routing]
        #v(sh(r1-title-gap))
        Router tauschen mit ihren Nachbarn Informationen über erreichbare Router und Pfadkosten aus.
        #v(sh(r1-text-gap))
        Aus Link Costs und angekündigten Pfadkosten wird der günstigste bekannte Next Hop ermittelt.
        #v(sh(r1-text-gap))
        *Routingtabelle von A (vereinfacht)*
        #v(sh(r1-route-gap))
        #block(width: 100%)[
          #set text(size: r1-table-size)
          #table(
            columns: r1-table-columns,
            stroke: 0.6pt + rt-pale,
            inset: (x: r1-table-pad-x, y: sh(r1-table-pad-y)),
            align: (left, center, center),
            fill: (x, y) => if y == 0 { rt-blue } else { white },
            table.header(
              text(fill: white, weight: "bold")[Ziel],
              text(fill: white, weight: "bold")[Next Hop],
              text(fill: white, weight: "bold")[Kosten],
            ),
            [B], [B], [1],
            [C], [B], [3],
            text(fill: rt-orange, weight: "bold")[D],
            text(fill: rt-orange, weight: "bold")[B],
            text(fill: rt-orange, weight: "bold")[2],
          )
        ]
      ], pad: sh(r1-pad)),
    )
    #v(sh(r1-section-gap))
    #rt-banner([Jeder Router entscheidet über den nächsten Hop – der vollständige Pfad muss nicht bekannt sein.], pad: sh(rt-banner-pad))
  ])
}

== Mesh Link Establishment (MLE)

#{
  let sh(x) = x * r2-height
  let mle-box(title, items) = rt-panel([
    #text(size: rt-heading, weight: "bold", fill: rt-blue)[#title]
    #v(sh(r2-title-gap))
    #list(spacing: sh(r2-list-gap), tight: true, ..items)
  ], pad: sh(r2-pad))
  rt-setup([
    #rt-panel([
      #text(size: rt-heading, weight: "bold")[Was ist MLE?]
      #v(sh(r2-intro-title-gap))
      Kontrollprotokoll zum Aufbau und zur Verwaltung von Netzwerkverbindungen sowie zum Austausch von Netzwerkinformationen.
    ], pad: sh(r2-intro-pad))
    #v(sh(r2-intro-gap))
    #grid(columns: r2-columns, gutter: r2-gap, align: top,
      mle-box([Verbindungsverwaltung], (
        [Nachbarn entdecken],
        [Router-Verbindungen aufbauen],
        [Parent-Child-Beziehungen verwalten],
        [Verbindungsqualität ermitteln],
      )),
      mle-box([Informationsaustausch], (
        [Link- und Pfadkosten verbreiten],
        [Leader- und Partitionsdaten austauschen],
        [Thread Network Data verteilen],
        [Änderungen im Netzwerk mitteilen],
      )),
    )
    #v(sh(r2-section-gap))
    #rt-banner([MLE liefert die Informationen, auf deren Grundlage die Router ihre Routingtabellen aktualisieren.], pad: sh(rt-banner-pad))
  ])
}

== Vergleich: Thread-Routing und RPL 

#{
  let sh(x) = x * r3-height
  rt-setup([
    #text(size: r3-intro-title-size, weight: "bold")[RPL – Routing Protocol for Low-Power and Lossy Networks]
    #v(sh(r3-intro-title-gap))
    #text(size: r3-intro-size)[IPv6-Routingprotokoll für ressourcenbeschränkte, verlustbehaftete Netzwerke (RFC 6550).]
    #v(sh(r3-intro-gap))
    #block(width: 100%)[
      #set text(size: r3-table-size)
      #set par(leading: r3-table-leading)
      #table(
        columns: r3-columns,
        stroke: 0.6pt + white,
        inset: (x: r3-cell-pad-x, y: sh(r3-cell-pad)),
        align: left + horizon,
        fill: (x, y) => if y == 0 { rt-blue } else { rt-pale },
        table.header(
          text(fill: white, weight: "bold")[Eigenschaft],
          text(fill: white, weight: "bold")[Thread],
          text(fill: white, weight: "bold")[RPL],
        ),
        [*Grundprinzip*], [Distance Vector], [Distance Vector],
        [*Routingstruktur*], [Zielabhängig, ohne Root-Hierarchie], [Root-orientierter DODAG mit Rank],
        [*Pfadbewertung*], [Additive Link Costs aus Link Quality], [Objective Function und Routingmetriken],
        [*Routinginformationen*], [Next Hop und Kosten je Zielrouter], [Parents und modusabhängige Abwärtsrouten],
        [*Informationsaustausch*], [MLE (Advertisements)], [ICMPv6 (DIO, DAO, DIS)],
        [*Verkehrsschwerpunkt*], [Beliebige Geräte im Mesh], [Zum und vom Root; auch Peer-to-Peer],
      )
    ]
    #v(sh(r3-section-gap))
    #rt-banner([Gleiches algorithmisches Grundprinzip, aber unterschiedliche Organisation der Routingstruktur.], pad: sh(rt-banner-pad))
  ])
}

// Quellen für Literaturverzeichnis:
// https://openthread.io/guides/thread-primer/network-discovery
// https://docs.silabs.com/openthread/latest/thread-fundamentals/05-routing-and-network-connectivity
// https://www.rfc-editor.org/rfc/rfc6550.html
// https://www.rfc-editor.org/rfc/rfc6551.html
