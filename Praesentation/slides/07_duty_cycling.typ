#import "../config.typ": writer_jan, write_slide_time

= Radio Duty Cycling 
// Jan – eigene schematische Darstellungen; Belege: ot-roles, ot-indirect, ot-cli.
#let dc-blue = rgb("#2d579c")
#let dc-pale = rgb("#e5eff4")
#let dc-dark = rgb("#23373b")
#let dc-orange = rgb("#eb811b")
#let dc-muted = rgb("#b8c5cc")

== Funkaktivität und Energiebedarf 
#{
  let height-factor = 1.0
  let sh(x) = x * height-factor
  set text(size: 18pt, fill: dc-dark)
  set par(leading: 0.6em, spacing: 0.5em)
  let activity(title, desc, path) = block(
    width: 100%, height: sh(155pt), fill: dc-pale,
    radius: 6pt, inset: 12pt, breakable: false,
  )[
    #text(weight: "bold", title)
    #v(sh(8pt))
    #block(height: sh(44pt), spacing: 0pt)[#desc]
    #image(path, width: 100%, height: sh(49pt), fit: "contain")
  ]
  grid(columns: (1fr, 1fr), gutter: 14pt, align: top,
    activity([Mesh Extender / MED], [Funkempfänger bleibt auch ohne laufende Datenübertragung eingeschaltet.], "../images/07_Activity_RX.svg"),
    activity([Sleepy End Device (SED)], [Funkempfänger wird zwischen Kommunikationsvorgängen deaktiviert.], "../images/07_Activity_SED.svg"),
  )
  v(sh(6pt))
  align(center)[#text(size: 13pt)[#text(fill: dc-blue)[■] Empfangsbereit #h(14pt) #text(fill: dc-orange)[■] Aktiv #h(14pt) #text(fill: dc-muted)[■] Ruhephase]]
  v(sh(10pt))
  block(width: 100%, fill: dc-pale, radius: 6pt, inset: 12pt)[
    #text(weight: "bold")[Duty Cycle des Funkmoduls]
    #v(sh(6pt))
    #grid(columns: (1fr, 1.3fr), gutter: 12pt, align: horizon,
      align(center, text(size: 28pt)[$D = frac(t_"aktiv", T)$]),
      [10 ms aktiv pro Sekunde: #linebreak() #text(weight: "bold")[1 % Duty Cycle] #linebreak() #text(size: 13pt)[Idealisiertes Rechenbeispiel]],
    )
  ]
  v(sh(10pt))
  block(width: 100%, fill: dc-blue, radius: 6pt, inset: sh(8pt))[
    #align(center)[#text(fill: white)[Weniger Funkaktivität spart Energie – auf Kosten der Empfangsbereitschaft.]]
  ]
}

== Sleepy End Device: indirekte Übertragung 
#{
  let height-factor = 1.0
  let sh(x) = x * height-factor
  let info-height = sh(132pt)
  let info-gap = sh(12pt)
  let total-height = 2 * info-height + info-gap
  set text(size: 18pt, fill: dc-dark)
  set par(leading: 0.55em, spacing: 0.45em)
  let info(title, body) = block(
    width: 100%, height: info-height, fill: dc-pale,
    radius: 6pt, inset: 12pt, spacing: 0pt, breakable: false,
  )[
    #text(weight: "bold", title)
    #v(sh(8pt))
    #body
  ]
  grid(columns: (1.3fr, 1fr), gutter: 14pt, align: top,
    block(width: 100%, height: total-height, fill: dc-pale,
      radius: 6pt, inset: 10pt, breakable: false)[
      #align(center + horizon)[
        #image("../images/07_SED_Sequence.svg", width: 100%, height: total-height - 20pt, fit: "contain")
      ]
    ],
    [#info([Polling-Verfahren], [Parent puffert Nachrichten. 
    
    
    Das SED wacht regelmäßig auf und fragt sie ab.])
     #v(info-gap)
     #info([Polling-Intervall], [*Kurz:* mehr Funkaktivität, weniger Wartezeit. #v(sh(6pt)) *Lang:* weniger Funkaktivität, mehr Wartezeit.])],
  )
  v(sh(12pt))
  block(width: 100%, fill: dc-blue, radius: 6pt, inset: sh(8pt))[
    #align(center)[#text(fill: white)[Das Polling-Intervall beeinflusst Energiebedarf und Empfangslatenz.]]
  ]
}
