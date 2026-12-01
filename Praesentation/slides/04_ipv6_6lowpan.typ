#import "../config.typ": writer_anthony, write_slide_time

//Fachlicher Hinweis: Die 2 Byte beziehen sich auf den minimalen komprimierten IPv6-Header im günstigen Fall, nicht auf den gesamten Funkframe. Zusätzliche Adressinformationen, Transport-Header und andere Felder können weiterhin Platz benötigen.
= 6LoWPAN #writer_anthony #write_slide_time("07:00")
== Begriffe #writer_anthony #write_slide_time("00:20")
Internet Protocol version 6 *(IPv6)* \
Wireless Personal Area Network *(WPAN)* \
Low-power Wireless Personal Area Networks *(LoWPAN)* \
\
IPv6 over Low-Power Wireless Personal Area Networks *(6LoWPAN)*

== 6LoWPAN #writer_anthony #write_slide_time("00:20")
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
    IP und 6LoWPAN Stack im Vergleich aus @vandervelden_evaluation_2023
  ],
  numbering: none,
)

// == Generic Header Compession  #writer_anthony #write_slide_time("00:20")

// === Generic Header Compression (6LoWPAN-GHC)

// - IP Header Compression *(6LoWPAN-IPHC)*
// - Fragmentation

// == Header Compression - Framegröße #write_slide_time("00:20")
// - Addresse mit Netzanteil und Hostanteil
// - Host auf mehreren Addressen erreichbar 


== Header Compression #writer_anthony #write_slide_time("00:40")

6LoWPAN IP Header Compression *(6LoWPAN-IPHC)*
- Nutzung von Netzwerkkontext und gemeinsamer Informationen

#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  inset: 1em,
  [
    *IPv6*
    - IPv6-Header: 40 Byte
    - kleinste MTU: 1280 Byte \
    \

    *Addresse Beispiel:* \
    - fe80:0000:0000:0000:347a:b43:e8ce:5db7 \ (8 Byte + 8 Byte = *16 Byte*)\
  ],

  [
    *IEEE 802.15.4*
    - Maximale Framegröße: 127 Byte
    \
    \
    *Adresse Beispiel 6LoWPAN:*\ 
    - 5db7 \ *(2 Byte)* 
  ],
)


== Header Compression - Paket Beispiel  #writer_anthony #write_slide_time("00:30")

#figure(
  image("../pictures/sensors-24-00073-g002.png", width: 100%),
  caption: [
    Header Compression eines DODAG Information Object (DIO) ohne Compession des ICMPv6 Teils aus @vandervelden_evaluation_2023
  ],
  numbering: none,
)

== Fragmentierung #writer_anthony #write_slide_time("01:00")

#figure(```
                     1                   2                   3
 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
|1 1 0 0 0|    datagram_size    |         datagram_tag          |
+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
```,
caption: "First Fragment aus RFC 4944",
supplement: "Abbildung"
)
#figure(```
                     1                   2                   3
 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
|1 1 1 0 0|    datagram_size    |         datagram_tag          |
+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
|datagram_offset|
+-+-+-+-+-+-+-+-+
```,
caption: "N-Fragment aus RFC 4944",
supplement: "Abbildung"
)





== Scopes in OpenThread #writer_anthony #write_slide_time("00:40")

// - Unicast
// - Multicast
// - Anycast

// - Geräte hören auf mehrer Adressen

#figure(
  caption: [OpenThread IPv6 Scopes aus @openthreadipv6addressing.],
  table(
    columns: (1fr, 1fr),
    align: center,
    [*Scope*], [*Präfix*],
    [Link-Local-Scope], [fe80::/16],
    [Link-Local FTDs und MEDs], [ff02::1],
    [Link-Local FTDs], [ff02::2],
    [Mesh-Local FTDs und MEDs], [ff03::1],
    [Mesh-Local FTDs], [ff03::2],
  
  ),
  numbering: none,
  // [Mesh-Local-Scope], [fd00::/8],
  // [Multicast-Scope], [ff00::/8],
  // [Unique-Local-Scope], [fc00::/7 (fc.. und fd..)],
  // [Global Scope], [2000::/3 (2000.. bis 3fff..)],
)

// Localhost: ::1 \
// Link-Local-Scope fe80.. \#nicht routbar \
// Multicast-Scope ff.. \
// Unique-Local-Scope fc.. fd.. \
// Global Scope 2.. 3.. 4.. 5..


== RLOC16 #writer_anthony #write_slide_time("00:20")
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



// #v(0.5em)

// // #align(center)[
// //   #text(
// //     size: 20pt,
// //     weight: "bold",
// //     fill: rgb("#eb811b"),
// //   )[6LoWPAN als Anpassungsschicht]
// // ]

// #v(1fr)
// #text(size: 9pt, fill: gray)[
//   Quellen: RFC 4944; RFC 6282
// ]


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


// == Ping und Traceroute #writer_anthony #write_slide_time("00:30")

// #grid(
//   columns: (1fr, 1fr),
//   gutter: 18pt,

//   [
//     *Ping (ICMPv6)*

//     - Erreichbarkeit testen
//     - Round-Trip-Time messen
//     - Paketverluste erkennen

//     ```sh
//     ping <IPv6-Adresse>
//     ```
//   ],

//   [
//     *Traceroute*

//     - IP-Routinghops untersuchen
//     - Pfadänderungen analysieren
//     - Unterstützung prüfen

//     ```sh
//     traceroute -6 <IPv6-Adresse>
//     ```
//   ],
// )

// #v(1em)

// #block(
//   fill: rgb("#f5f7f7"),
//   radius: 6pt,
//   inset: 12pt,
// )[
//   *Achtung:*

//   Traceroute zeigt IP-Hops, aber nicht zwingend
//   jeden einzelnen Funkhop im Thread-Mesh.
// ]

// #v(1fr)
// #text(size: 9pt, fill: gray)[
//   Quellen: OpenThread – CLI Reference;
//   RFC 4443 (ICMPv6)
// ]


// == Wireshark: Ping #writer_anthony #write_slide_time("01:00")


// - TODO Bild noch einfügen


// == Wireshark: Fragmentierung #writer_anthony #write_slide_time("01:00")
// - TODO Bild noch einfügen