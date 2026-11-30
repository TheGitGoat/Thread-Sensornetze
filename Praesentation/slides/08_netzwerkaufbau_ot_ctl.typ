#import "../config.typ": writer_lotte

= Netzwerkmanagement

== Netzwerkmanagement mit ot-ctl #writer_lotte

#block(
  fill: rgb("#f5f7f7"),
  radius: 6pt,
  inset: 12pt,
)[
  *ot-ctl*

  Kommandozeilenwerkzeug zur Steuerung einer
  OpenThread-Instanz, beispielsweise auf einem
  Linux-basierten OpenThread Border Router.
]

#v(0.5em)

#block(
  fill: rgb("#334a66"),
  radius: 6pt,
  inset: 14pt,
)[
  #text(fill: white, size: 20pt)[
    \$ docker exec -it otbr ot-ctl
  ]
]

#v(0.8em)

- Netzwerkparameter konfigurieren
- Gerätestatus und IPv6-Adressen anzeigen
- Nachbarn und Routinginformationen untersuchen
- Diagnosebefehle und Tests ausführen

#v(0.8em)

#v(1fr)
#text(size: 9pt, fill: gray)[
  Quelle: @openthread-cli
]


== Wichtige CLI-Befehle #writer_lotte

#table(
  columns: (1.3fr, 2.2fr),
  stroke: 0.8pt + rgb("#dddddd"),
  inset: 9pt,

  table.header(
    [*Befehl*],
    [*Funktion*],
  ),

  [`state`],
  [Aktuelle Thread-Rolle anzeigen],

  [`child/router/neighbor table`],
  [Knoten der entsprechenden Rollen untersuchen],

  [`dataset active`],
  [Aktiven Netzwerkdatensatz anzeigen],

  [`ping <IPv6-Adresse>`],
  [IPv6-Erreichbarkeit prüfen],

  [`meshdiag topology children`],
  [Topology inkl. aller Children anzeigen],
)
#text(size: 15pt)[
Weitere Befehle: #link("https://openthread.io/reference/cli/concepts/netdata")
]

#v(0.8em)

#text(size: 12pt)[
  Beispiel auf einem Border Router:
]
HIER BILDER AUS DER CLI EINFÜGEN

```sh
sudo ot-ctl state
sudo ot-ctl ipaddr
sudo ot-ctl router table
```

#v(1fr)
#text(size: 9pt, fill: gray)[
  Quelle: @openthread-cli
]


== Netzwerkaufbau: Grundlegender Ablauf #writer_lotte

#align(center)[
  #table(
    columns: (auto, 1fr),
    stroke: 0.8pt + rgb("#dddddd"),
    inset: 10pt,

    [*1*], [Netzwerkparameter festlegen],
    [*2*], [Thread-Schnittstelle aktivieren],
    [*3*], [Thread-Protokoll starten],
    [*4*], [Weitere Geräte mit gültigen Zugangsdaten verbinden],
    [*5*], [Rollen und Erreichbarkeit prüfen],
  )
]

#v(1em)

*Beispiel: Neues Testnetz auf einem CLI-Gerät*

```sh
dataset init new
dataset commit active
ifconfig up
thread start
state
```

#v(1fr)
#text(size: 9pt, fill: gray)[
  Quelle: @openthread-cli
]
