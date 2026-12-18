// typst/lists/bibliography-list/sample.typ
#import "preset.typ": bibliography-list

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#let refs = (
  [Castro, M. and Liskov, B. (1999) ‘Practical Byzantine fault tolerance’, *OSDI*, 99, pp. 173–186.],
  [Lamport, L. (1978) ‘Time, clocks, and the ordering of events in a distributed system’, *CACM*, 21(7), pp. 558–565.],
  [Ongaro, D. and Ousterhout, J. (2014) ‘In search of an understandable consensus algorithm’, *USENIX ATC*, pp. 305–319.],
)

#stack(
  spacing: 10pt,
  bibliography-list(theme: "light", title: "References (Harvard)", entries: refs),
  bibliography-list(theme: "dark", title: "References (IEEE)", numbered: true, entries: refs),
)
