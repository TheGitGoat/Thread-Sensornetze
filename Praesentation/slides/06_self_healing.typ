#import "../config.typ": writer_jan, writer_anthony, write_slide_time


= Self-Healing Mesh
// Jan

// Gestaltung: height-factor pro Folie anpassen (z.B. 0.9 oder 1.1).
// Eigene schematische Darstellungen; Belege siehe thread_quellen.bib.
#let blue = rgb("#2d579c")
#let cyan = rgb("#00a9ce")
#let pale = rgb("#e5eff4")
#let dark = rgb("#23373b")
#let orange = rgb("#eb811b")
#let muted = rgb("#b8c5cc")
#let leader = rgb("#222222")
#let panel(body, fill: pale, fg: dark, pad: 10pt) = block(
  width: 100%, fill: fill, radius: 6pt, inset: (x: 12pt, y: pad),
  spacing: 0pt, breakable: false,
)[
  #set text(fill: fg)
  #body
]
#let banner(body, pad: 9pt) = panel(align(center, body), fill: blue, fg: white, pad: pad)
#let tile(body, fill: blue, fg: white, ht: 38pt) = block(
  width: 100%, height: ht, fill: fill, radius: 5pt,
  spacing: 0pt, breakable: false,
)[#place(center + horizon)[#text(fill: fg, weight: "bold")[#body]]]
#let router(label, fill: blue, w: 42pt, ht: 34pt) = block(
  width: w, height: ht, spacing: 0pt,
)[
  #place(top + left)[#polygon(fill: fill, stroke: none,
    (7pt, 0pt), (w - 7pt, 0pt), (w, 7pt), (w, ht - 7pt),
    (w - 7pt, ht), (7pt, ht), (0pt, ht - 7pt), (0pt, 7pt))]
  #place(center + horizon)[#text(fill: white, size: 15pt, weight: "bold")[#label]]
]
#let setup(body) = {
  set text(size: 18pt, fill: dark)
  set par(leading: 0.45em, spacing: 0.55em)
  set list(spacing: 5pt)
  body
}

// Durchgehende Kanten und Pfeilspitzen im selben Koordinatensystem.
#let mesh-diagram(failed: false, height-factor: 1.0) = layout(size => {
  let w = size.width
  let ht = 104pt * height-factor
  let nw = 42pt
  let nh = 34pt
  let x1 = 24pt
  let x2 = w - 24pt - nw
  let y1 = 0pt
  let y2 = ht - nh
  let cx1 = x1 + nw / 2
  let cx2 = x2 + nw / 2
  let cy1 = y1 + nh / 2
  let cy2 = y2 + nh / 2

  // Kante von links nach rechts oder oben nach unten.
  let edge(x, y, len, vertical: false, active: false, broken: false) = {
    let col = if active { orange } else { muted }
    let pen = if broken { (paint: col, thickness: 1.5pt, dash: "dashed") } else { (paint: col, thickness: if active { 2.4pt } else { 1.5pt }) }
    let tip = 6pt
    let gap = 2pt
    let shaft = len - 2 * gap - (if active { tip } else { 0pt })
    if vertical {
      place(top + left, dx: x, dy: y + gap, line(end: (0pt, shaft), stroke: pen))
      if active {
        place(top + left, dx: x - tip / 2, dy: y + len - gap - tip,
          polygon(fill: col, stroke: none, (0pt, 0pt), (tip, 0pt), (tip / 2, tip)))
      }
    } else {
      place(top + left, dx: x + gap, dy: y, line(end: (shaft, 0pt), stroke: pen))
      if active {
        place(top + left, dx: x + len - gap - tip, dy: y - tip / 2,
          polygon(fill: col, stroke: none, (0pt, 0pt), (tip, tip / 2), (0pt, tip)))
      }
    }
  }

  block(width: w, height: ht, spacing: 0pt, breakable: false)[
    // Kanten zuerst, Knoten im Vordergrund.
    #edge(x1 + nw, cy1, x2 - x1 - nw, active: not failed, broken: failed)
    #edge(cx2, y1 + nh, y2 - y1 - nh, vertical: true, active: not failed, broken: failed)
    #edge(cx1, y1 + nh, y2 - y1 - nh, vertical: true, active: failed)
    #edge(x1 + nw, cy2, x2 - x1 - nw, active: failed)
    #place(top + left, dx: x1, dy: y1, router([A]))
    #place(top + left, dx: x2, dy: y1, router(if failed { [B ×] } else { [B] }, fill: if failed { muted } else { blue }))
    #place(top + left, dx: x1, dy: y2, router([C]))
    #place(top + left, dx: x2, dy: y2, router([D]))
  ]
})

== Dynamisches Rerouting
// Belege: silabs-routing, ot-mle, thread-fundamentals. Eigene schematische Topologie. Keine Garantie unterbrechungsfreier Zustellung.
#{
  let height-factor = 1.0
  let h(x) = x * height-factor
  setup([
    #grid(columns: (1fr, 1fr), gutter: 16pt, align: top,
      [#panel([#align(center)[*Vor dem Ausfall*]
        #v(h(10pt))
        #mesh-diagram(height-factor: height-factor)
        #v(h(10pt))
        #align(center)[A → B → D]
      ], pad: h(14pt))],
      [#panel([#align(center)[*Nach dem Ausfall von B*]
        #v(h(10pt))
        #mesh-diagram(failed: true, height-factor: height-factor)
        #v(h(10pt))
        #align(center)[A → C → D]
      ], pad: h(14pt))],
    )
    #v(h(12pt))
    #grid(columns: (1fr, 1fr, 1fr), gutter: 10pt,
      panel([*1. Erkennen*

Link / Router fällt aus.], pad: h(10pt)),
      panel([*2. Aktualisieren*

Routingwissen ändert sich.], pad: h(10pt)),
      panel([*3. Umleiten*

Alternativer Next Hop.], pad: h(10pt)),
    )
    #v(h(10pt))
    #banner([Self-Healing setzt einen tatsächlich verfügbaren Ersatzpfad voraus.], pad: h(9pt))
  ])
}

== Was passiert bei einem Geräteausfall?
// Belege: silabs-routing, ot-roles, ot-hardware, thread-fundamentals.
#{
  let height-factor = 1.0
  let h(x) = x * height-factor
  let box-height = h(116pt)
  let failure-box(symbol, title, description) = block(
    width: 100%, height: box-height, fill: pale, radius: 6pt,
    inset: (x: 12pt, y: h(12pt)), spacing: 0pt, breakable: false,
  )[
    #grid(columns: (48pt, 1fr), rows: (34pt,), align: left + horizon,
      symbol, text(weight: "bold")[#title],
    )
    #v(h(8pt))
    #description
  ]
  setup([
    #grid(columns: (1fr, 1fr), column-gutter: 12pt, row-gutter: h(12pt), align: top,
      failure-box(router([×], fill: blue), [Mesh Extender fällt aus],
        [Alternative Route wird gewählt, sofern vorhanden.]),
      failure-box(router([×], fill: leader), [Leader fällt aus],
        [Ein anderer Router kann die Leaderrolle übernehmen.]),
      failure-box(router([P]), [Parent fällt aus],
        [Ein betroffenes End Device muss sich erneut anbinden.]),
      failure-box(block(width: 42pt, height: 34pt, spacing: 0pt)[
        #place(center + horizon)[#text(fill: orange, size: 24pt)[↔ ×]]
      ], [Funkpfad fehlt vollständig],
        [Netz kann sich in getrennte Partitionen aufteilen.]),
    )
    #v(h(13pt))
    #banner([Selbstheilung bedeutet Anpassung, nicht garantierte Erreichbarkeit.], pad: h(10pt))
  ])
}

== Open Thread Network Simulator (OTNS) #writer_anthony #write_slide_time("03:00")

=== Geräte
- 1x Border Router
- 3x Full Thread Device
- 3x Sleepy End Device

=== Szenaren
- Netzwerkaufbau
- Ausfall eines Routers
// - Veränderung der Topologie

// == Live-Demo: Routerausfall
// // Beleg: ot-cli, ot-hardware. CLI-Befehle direkt auf Board oder mit ot-ctl auf OTBR. Stabile Mesh-Local EID als Ping-Ziel verwenden; nicht RLOC. Alternative Topologie vorab nachweisen. Keine gemessenen Ergebnisse behauptet.
// #{
//   let height-factor = 1.0
//   let h(x) = x * height-factor
//   setup([
//     #grid(columns: (1.15fr, 1fr), gutter: 15pt, align: top,
//       [#panel([*Versuchsablauf*
//         #v(h(5pt))
//         + Mesh mit zwei möglichen Funkpfaden aufbauen
//         + Routingtabellen dokumentieren
//         + Kontinuierliche IPv6-Pings starten
//         + Router auf dem aktiven Pfad ausschalten
//         + Erreichbarkeit und Next Hop erneut prüfen
//       ], pad: h(12pt))],
//       [#panel([*Diagnose auf dem Router*
//         #v(h(5pt))
//         #text(size: 16pt)[`router table`]
//         #v(h(4pt))
//         #text(size: 16pt)[`neighbor table`]
//         #v(h(4pt))
//         #text(size: 16pt)[`state`]
//       ], pad: h(12pt))
//       #v(h(10pt))
//       #panel([*Messgrößen*
//         - Ausbleibende Echo Replies
//         - Zeit bis zur ersten neuen Antwort
//         - Änderung des Next Hops
//       ], pad: h(12pt))],
//     )
//     #v(h(12pt))
//     #banner([Vorher und nachher vergleichen: gleicher IPv6-Zielknoten, anderer Funkpfad.], pad: h(9pt))
//   ])
// }
