#import "../ufrj.typ": *

= Fundamentação teórica <cap-fundamentacao>
/*
No @cap-fundamentacao, mostramos a fundamentação teórica por trás das decisões de design que tomamos
para a implementação dos tipos de união em Pallene. Começamos com as características fundamentais da
linguagem, suas diferenças para Lua, como funciona a transpilação #emph[ahead-of-time] para C, como
a API de Lua é usada, e os compromissos que Pallene assume no seu design. Em seguida, explicamos em
detalhes o que são tipos de união, suas características e como outras linguagens os implementam. Por
fim, falamos sobre como os fundamentos de Pallene afetaram as decisões de #emph[design] finais de
projeto.
*/

Para implementar tipos de união em Pallene, temos que nos preocupar com as características
fundamentais e objetivos da linguagem. A


== Seções e listas

Use `=` para capítulo, `==` para seção, `===` para subseção e assim por diante, até
o quinto nível.

=== Alíneas e subalíneas

Itens com `+` viram alíneas, e os itens aninhados viram subalíneas:

+ primeira alínea:
  + primeira subalínea;
  + segunda subalínea;
+ segunda alínea.
/*
== Citações

As obras ficam em `pos-textuais/referencias.bib`, e só as citadas aparecem na lista
de referências.

=== Citação indireta

Um algoritmo pode ser analisado pelo tempo que consome em função do tamanho da
entrada @cormen2012. Com a autoria na frase: segundo #citar-autor(<knuth1984>), um
programa também é um texto para pessoas. Várias obras de uma vez: @knuth1984
@turing1937.

=== Citação direta

Até três linhas, fica no próprio parágrafo:
#citacao-curta(<turing1937>, pagina: "231")[We may compare a man in the process of
computing a real number to a machine which is only capable of a finite number of
conditions].

Com mais de três linhas, vai em bloco recuado em 4 cm, com letra menor e sem aspas:

#citacao-longa(<knuth1984>, pagina: "97")[
  Let us change our traditional attitude to the construction of programs: Instead of
  imagining that our main task is to instruct a computer what to do, let us
  concentrate rather on explaining to human beings what we want a computer to do.
]

=== Citação de citação

Quando não houve acesso à obra original, só a obra consultada entra nas referências:
#apud("Sobrenome", 1990, <cormen2012>, 25).

Notas de rodapé também funcionam.#footnote[Texto da nota de rodapé.]
*/
