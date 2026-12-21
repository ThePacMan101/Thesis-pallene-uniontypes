#import "../ufrj.typ": *

#resumo-en(palavras-chave: ("Gradual Typing", "Type Systems", "Union Types", "Compilers"))[
  Types in programming languages are extremely useful tools. They provide programmers with more
  explicitude and higher confidence in the correctness of their programs. Type systems are
  extensible in several ways, and one of those that delivers the greatest gain is the addition of
  union types. They allow representing a range of useful structures in real-world programs with more
  ease and correctness. Pallene is a sister language to Lua, with static typing meant to be used
  alongside Lua in a scripting paradigm, where performance-intensive parts of a program are written
  in it. One of the core garantees of Pallene is that, upon erasing type annotations, it must behave
  the same as Lua. In this work, we describe an approach for the implementation of this extension of
  the type system in Pallene, taking into account design premises and performance needs required for
  the adoption of the functionality in production.
]
