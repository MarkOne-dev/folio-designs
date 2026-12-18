// typst/theorem-box/sample.typ
#import "preset.typ": theorem-box

#set page(width: 14cm, height: auto, margin: 12pt, fill: rgb("#E4E4E7"))
#set text(size: 10pt, font: "Libertinus Serif")

#stack(
  spacing: 8pt,
  theorem-box(theme: "light", kind: "Theorem", number: "3.1", title: "Convergence")[
    Every bounded monotone sequence of real numbers converges to its supremum.
  ],
  theorem-box(theme: "light", kind: "Proof", qed: true)[
    Let $S = sup {a_n}$. For any $epsilon > 0$, there exists $N$ such that $S - epsilon < a_N <= S$.
  ],
  theorem-box(theme: "dark", kind: "Definition", number: "2.4", title: "Linearizability")[
    A concurrent history is linearizable if each operation appears to take effect atomically at a single point between its invocation and response.
  ],
)
