#import "../config.typ": writer_anthony, write_slide_time

//Fachlicher Hinweis: Die 2 Byte beziehen sich auf den minimalen komprimierten IPv6-Header im günstigen Fall, nicht auf den gesamten Funkframe. Zusätzliche Adressinformationen, Transport-Header und andere Felder können weiterhin Platz benötigen.
= 6LoWPAN #writer_anthony #write_slide_time("04:00")
== Begriffe #writer_anthony #write_slide_time("00:20")
Internet Protocol version 6 *(IPv6)* \
Low-power Wireless Personal Area Networks *(LoWPAN)* \
\
IPv6 over Low-Power Wireless Personal Area Networks *(6LoWPAN)*

== LoWPAN #writer_anthony #write_slide_time("00:20")
=== IEEE 802.3 (Ethernet) und IEEE 802.11 (Wi-Fi)
- Klassische Netze
Overhead bei:
- Routing
- Informatinen im Header

=== IEEE 802.15.4 (WPAN)
- leichtgewichtig und effizient

== 6LoWPAN Stack  #writer_anthony #write_slide_time("00:30")
#figure(
  image("../pictures/sensors-24-00073-g001.png", width: 80%),
  caption: [
    IPHC: https://mdpi-res.com/sensors/sensors-24-00073/article_deploy/html/images/sensors-24-00073-g001.png
  ],
)

== 6LoWPAN-GHC  #writer_anthony #write_slide_time("00:20")
Generic Header Compression (6LoWPAN-GHC)


IP Header Compression *(6LoWPAN-IPHC)*

- Header Compression
- Fragmentierung

== Header Compression - Framegröße #write_slide_time("20:00")
- Addresse mit Netzanteil und Hostanteil
- Host auf mehreren Addressen erreichbar 


== Header Compression - Herausforderungen #writer_anthony #write_slide_time("00:40")
- bisheriges Protokoll nur UDP
- 


#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  inset: 1em,
  [
    *IPv6*
    - IPv6-Header: 40 Byte
    - kleinste MTU: 1280 Byte
    Beispiel IPv6: (8 Byte + 8 Byte)\
    fe80:0000:0000:0000 : 347a:b43:e8ce:5db7
  ],

  [
    *IEEE 802.15.4*
    - Maximale Framegröße: 127 Byte
    // - Begrenzte Bandbreite und Energie
    \
    \
    Bsp 6LoWPAN: (2Byte) \ 5db7
  ],
)



== Header Compression bei ICMPv6  #writer_anthony #write_slide_time("00:30")

#figure(
  image("../pictures/sensors-24-00073-g002.png", width: 100%),
  caption: [
    IPHC: https://mdpi-res.com/sensors/sensors-24-00073/article_deploy/html/images/sensors-24-00073-g002.png
  ],
)



== Fragmentierung #writer_anthony #write_slide_time("01:00")

todo



== Scopes #writer_anthony #write_slide_time("00:40")

Geräte hören auf mehrer Adressen

Scopes: \
Localhost: ::1 \
Link-Local-Scope fe80.. \#nicht routbar \
Multicast-Scope ff.. \
Unique-Local-Scope fc.. fd.. \
Global Scope 2.. 3.. 4.. 5..




== RLOC16 - Zusammensetzung #writer_anthony #write_slide_time("00:20")
#figure(
  image("../pictures/ot-primer-rloc.png", width: 80%),
  caption: [
    Zusammensetzung IPv6 und RLOC16 @openthreadRlocStandard
  ],
)







// == Warum wird 6LoWPAN benötigt? #writer_anthony





// #v(1em)

// #block(
//   fill: rgb("#f5f7f7"),
//   radius: 6pt,
//   inset: 12pt,
// )[
//   *Das Problem:*

//   IPv6 muss effizient über Funkverbindungen mit
//   sehr kleinen Frames übertragen werden.
// ]



// https://www.nxp.com/docs/en/application-note/AN12099.pdf?cid=nxpic



#v(0.5em)

// #align(center)[
//   #text(
//     size: 20pt,
//     weight: "bold",
//     fill: rgb("#eb811b"),
//   )[6LoWPAN als Anpassungsschicht]
// ]

#v(1fr)
#text(size: 9pt, fill: gray)[
  Quellen: RFC 4944; RFC 6282
]


// == Aufgaben von 6LoWPAN #writer_anthony

// #v(4em)

// #grid(
//   columns: (1fr, 1fr),
//   gutter: 14pt,

//   block(
//     fill: rgb("#f5f7f7"),
//     radius: 6pt,
//     inset: 12pt,
//   )[
//     *Header Compression*

//     ableitbare Redundanz in IPv6-Header reduzieren
//   ],

//   block(
//     fill: rgb("#f5f7f7"),
//     radius: 6pt,
//     inset: 12pt,
//   )[
//     *Mesh-Weiterleitung*

//     Kommunikation über mehrerer Funkhops
//   ],

//   block(
//     fill: rgb("#f5f7f7"),
//     radius: 6pt,
//     inset: 12pt,
//   )[
//     *Fragmentierung*

//     großen Payload auf mehrere Frames austeilen
//   ],

//   block(
//     fill: rgb("#f5f7f7"),
//     radius: 6pt,
//     inset: 12pt,
//   )[
//     *Reassemblierung*

//     Fragmentierung beim Empfänger umkehren
//   ],
// )

// #v(1fr)
// #text(size: 9pt, fill: gray)[
//   Quellen: RFC 4944; RFC 6282
// ]










// == Beispiel: IPv6 Header Compression #writer_anthony

// #align(center)[
//   *Unkomprimierter IPv6-Header*

//   #v(0.3em)

//   #box(
//     width: 85%,
//     fill: rgb("#23373b"),
//     radius: 5pt,
//     inset: 8pt,
//   )[
//     #align(center)[
//       #text(fill: white, weight: "bold")[40 Byte]
//     ]
//   ]

//   #v(0.4em)

//   #text(size: 18pt, fill: rgb("#eb811b"))[↓]

//   #v(0.4em)

//   *6LoWPAN Header Compression (IPHC)*

//   #v(0.3em)

//   #box(
//     width: 35%,
//     fill: rgb("#eb811b"),
//     radius: 5pt,
//     inset: 8pt,
//   )[
//     #align(center)[
//       #text(fill: white, weight: "bold")[
//         Im Idealfall 2 Byte
//       ]
//     ]
//   ]
// ]

// #v(0.5em)

// - Ableitbare Adressinformationen entfallen
// - Gemeinsamer Netzwerkkontext wird genutzt
// - Tatsächliche Größe hängt vom Paket ab

// #v(0.3em)

// #text(size: 9pt, fill: gray)[
//   Quelle: RFC 6282
// ]

// == Grundlagen IPv6 #writer_anthony



// IPv6 Adresse 128bit \
// Netzwerkprefix - Geräteaddresse \
// 64 bit #h(4cm) 64 bit \


// TODO Q: https://www.elektronik-kompendium.de/sites/net/2107111.htm

// == RLOC16 - Postfix #writer_anthony
// #figure(
//   image("../pictures/ot-primer-rloc16.png", width: 80%),
//   caption: [
//     RLOC16 Kindaddresse @openthreadRloc16image
//   ],
// )




// == RLOC16 - Beispiel #writer_anthony
// #figure(
//   image("../pictures/ot-primer-rloc-topology-change.png", width: 50%),
//   caption: [
//     Router im Kindern und Addresse @openthreadRlocTopologyChangeStandard
//   ],
// )

// = IPv6-Kommunikation

// == IPv6-Adressen in Thread #writer_anthony

// #table(
//   columns: (1.4fr, 2.4fr),
//   stroke: 0.8pt + rgb("#dddddd"),
//   inset: 10pt,

//   table.header(
//     [*Adresstyp*],
//     [*Verwendung*],
//   ),

//   [Link-Local],
//   [Kommunikation auf einem einzelnen Link],

//   [Mesh-Local EID],
//   [Stabile Adressierung innerhalb des Thread-Mesh],

//   [RLOC],
//   [Topologieabhängige Lokalisierung und Weiterleitung],

//   [Weitere Präfix-Adressen],
//   [Kommunikation über Netzgrenzen, je nach Konfiguration],
// )

// #v(1em)

// - IPv6 ist Bestandteil der Thread-Netzwerkschicht
// - Geräte können mehrere IPv6-Adressen besitzen
// - Border Router ermöglichen externe IPv6-Konnektivität

// #v(1fr)
// #text(size: 9pt, fill: gray)[
//   Quelle: OpenThread – IPv6 Addressing
// ]


== Ping und Traceroute #writer_anthony 

#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,

  [
    *Ping (ICMPv6)*

    - Erreichbarkeit testen
    - Round-Trip-Time messen
    - Paketverluste erkennen

    ```sh
    ping <IPv6-Adresse>
    ```
  ],

  [
    *Traceroute*

    - IP-Routinghops untersuchen
    - Pfadänderungen analysieren
    - Unterstützung prüfen

    ```sh
    traceroute -6 <IPv6-Adresse>
    ```
  ],
)

#v(1em)

#block(
  fill: rgb("#f5f7f7"),
  radius: 6pt,
  inset: 12pt,
)[
  *Achtung:*

  Traceroute zeigt IP-Hops, aber nicht zwingend
  jeden einzelnen Funkhop im Thread-Mesh.
]

#v(1fr)
#text(size: 9pt, fill: gray)[
  Quellen: OpenThread – CLI Reference;
  RFC 4443 (ICMPv6)
]


== Wireshark: Ping #writer_anthony #write_slide_time("20:00")


- TODO Bild noch einfügen


== Wireshark: Fragmentierung #writer_anthony #write_slide_time("20:00")
- TODO Bild noch einfügen