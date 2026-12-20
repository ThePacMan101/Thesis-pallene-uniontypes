#import "../ufrj.typ": *

= Desenvolvimento <cap-desenvolvimento>

Toda figura, tabela ou quadro tem legenda acima e fonte abaixo. O rótulo no
fim, como `<fig-etapas>`, serve para citar o elemento no texto: @fig-etapas, @tab-tempos e
@qua-linguagens.

== Figuras

#container(
  legenda: [Etapas do trabalho],
  fonte: [Elaborado pelo autor.],
)[
  #image("../imagens/exemplo.svg", width: 80%)
] <fig-etapas>

== Tabelas

Tabelas apresentam dados numéricos e não têm bordas laterais.

#container(
  legenda: [Tempo de execução por tamanho de entrada (valores fictícios)],
  fonte: [Elaborado pelo autor.],
  tipo: "tabela",
)[
  #tabela(
    columns: (1fr, 1fr, 1fr),
    align: center,
    [Entradas], [Método A (ms)], [Método B (ms)],
    [1.000], [12], [9],
    [10.000], [130], [74],
    [100.000], [1.420], [690],
  )
] <tab-tempos>

== Quadros

Quadros apresentam texto e têm todas as bordas.

#container(
  legenda: [Comparação entre linguagens],
  fonte: [Elaborado pelo autor.],
  tipo: "quadro",
)[
  #quadro(
    columns: (auto, 1fr, 1fr),
    align: left + horizon,
    [Linguagem], [Tipagem], [Gerência de memória],
    [C], [Estática], [Manual],
    [Java], [Estática], [Coletor de lixo],
    [Python], [Dinâmica], [Contagem de referências e coletor de lixo],
  )
] <qua-linguagens>
