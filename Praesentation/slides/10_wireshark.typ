#import "../config.typ": writer_anthony, write_slide_time, cropped-image

= Sniffer mit Wireshark #write_slide_time("04:00")

== Over-the-Air Packet Sniffing #writer_anthony #write_slide_time("00:40")

=== Komponenten
- Thread-Netzwerk
- 802.15.4 Sniffer
- Netzwerkinterface
- Wireshark

=== Informationen
- IEEE 802.15.4 Funkkanal
- IEEE 802.15.4 Schlüssel

== Vorbereitung der Sniffer Hardware #writer_anthony #write_slide_time("00:40")
- Ebyte E104-BT5040UA Bluetooth-Stick
- Flashen der Nordic nRF802154 Firmware
- Nordic Wireshark Interface in Python
#figure(
  image("../pictures/2022161134211859.jpg", width: 35%),
  caption: [
    E104-BT5040UA aus @cdebyte2022image
  ],
  numbering: none,
)

== Paketmitschnitt - Ping #writer_anthony #write_slide_time("00:40")
#figure(
  image("../pictures/wireshark-ping.png"),
  caption: [Wireshark Ping und Child Kommunikation],
  numbering: none,
  
)

== Paketmitschnitt - Fragmentierung #writer_anthony #write_slide_time("00:30")
#figure(
  image("../pictures/wireshark-fragment.png"),
  caption: [Wireshark Fragmente],
  numbering: none,
  
)

== Paketmitschnitt - MLE #writer_anthony #write_slide_time("00:30")
#figure(
  image("../pictures/wireshark-mle-linklocal.png"),
  caption: [Wireshark MLE Advertisement und Child Parent Kommunikation],
  numbering: none,
  
)
#figure(
  image("../pictures/wireshark-mle-linklocal-table.png"),
  caption: [Wireshark MLE Routing Table],
  numbering: none,
  
)

== Wireshark und Sniffer im Projekt  #writer_anthony #write_slide_time("00:30")

- Unabhängiges Beobachtungswerkzeug

- Debugging und Verifizierung von ot-cli

- komplexe Informationen nur schwer auswertbar

// == Was sehen wir im Paketmitschnitt? #writer_anthony

// #v(3em)

// #table(
//   columns: (1.2fr, 2.2fr),
//   stroke: 0.8pt + rgb("#dddddd"),
//   inset: 9pt,

//   table.header(
//     [*Protokoll*],
//     [*Beobachtbare Informationen*],
//   ),

//   [IEEE 802.15.4],
//   [MAC-Adressen, Frame-Typ, Sequenznummer],

//   [6LoWPAN],
//   [Komprimierung und Fragmentierung],

//   [IPv6],
//   [Quell- und Zieladressen],

//   [ICMPv6],
//   [Echo Request und Echo Reply],

//   [MLE],
//   [Nachbarschafts- und Kontrollnachrichten],
// )

// #v(0.8em)

// #block(
//   fill: rgb("#f5f7f7"),
//   radius: 6pt,
//   inset: 10pt,
// )[
//   *Live-Demo:*

//   Ping auslösen und die zugehörigen Pakete
//   im Mitschnitt identifizieren.
// ]

// #v(1fr)
// #text(size: 9pt, fill: gray)[
//   Quellen: Wireshark – Display Filter Reference;
//   OpenThread – Thread Primer
// ]