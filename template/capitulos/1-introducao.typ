#import "../ufrj.typ": *

= Introdução <cap-introducao>

Linguagens com tipagem dinâmica estão cada vez mais populares em uma grande variedade
de aplicações, porém a performance costuma não ser um de seus pontos altos. Ao longo dos anos,
surgiram diversas formas de abordar esse problema, dentre elas compiladores JIT, adição de
sistemas de tipos estáticos e o uso de módulos compilados #emph[ahead-of-time] em conjunto com
#emph[scripting]. Cada uma dessas abordagens tem suas vantagens e desvantagens.

Pallene é uma linguagem irmã de Lua, projetada para ser usada em conjunto com ela em um contexto
de #emph[scripting]. Seu código é transpilado #emph[ahead-of-time] para C, usando a API de Lua
para se comunicar com o #emph[script].

Pallene é capaz de gerar código eficiente em grande parte graças à adição de anotações de tipos à
linguagem. Essas anotações, porém, não são úteis apenas para gerar código eficiente. Quando bem
utilizadas, elas também autodocumentam o código no qual estão presentes e asseguram maior confiança
no nível de corretude do programa por meio da etapa de checagem de tipos. Com este trabalho temos
como objetivo aplicar uma melhoria no sistema de tipos de Pallene visando principalmente a expansão
da expressividade na linguagem, enquanto esforça-se por manter os demais ganhos de Pallene
(performance e corretude).

Além de Lua, há outras linguagens com tipagem dinâmica que têm uma versão tipada para atuar
em conjunto consigo. Para JavaScript, por exemplo, existe a linguagem TypeScript, que adiciona uma
etapa de checagem de tipos antes da execução, ajudando o programador a ganhar expressividade e
assegurar corretude, embora sem ganhos de performance. Para Lua, Teal cumpre um papel semelhante,
adicionando anotações de tipos com foco em expressividade e corretude, mas também sem ganhos de
desempenho.

Tanto Teal quanto TypeScript têm tipos de união. Essa funcionalidade é muito útil para
programas que precisem representar dados opcionais ou que possam ter muitas formas. Um caso
de uso clássico é um mapa. Dado um mapa de inteiros para #emph[strings], é natural que a função de
retorno da consulta de uma chave em um mapa retorne um valor opcional. Outro uso clássico é
na representação de variantes de um mesmo domínio, por exemplo, uma forma geométrica que pode
ser um círculo ou um retângulo.

Diferentemente de TypeScript e Teal, nos quais os tipos são descartados antes da execução, em
Pallene eles precisam ser representados de forma eficiente no código C gerado, o que torna a
implementação desse recurso um desafio central do projeto. Apesar disso, existem linguagens
de programação de sistemas compiladas #emph[ahead-of-time] para código de máquina, como Pallene,
que implementam tipos de união. Alguns exemplos são Rust, Zig e Swift. Ao final deste trabalho,
compararemos os resultados atingidos com algumas dessas linguagens, e descreveremos nossas
conclusões.

== Organização do texto

No @cap-fundamentacao, mostramos a fundamentação teórica por trás das decisões de design que tomamos
para a implementação dos tipos de união em Pallene. Começamos com as características fundamentais da
linguagem, suas diferenças para Lua, como funciona a transpilação #emph[ahead-of-time] para C, como
a API de Lua é usada, e os compromissos que Pallene assume no seu design. Em seguida, explicamos em
detalhes o que são tipos de união, suas características e como outras linguagens os implementam. Por
fim, falamos sobre como os fundamentos de Pallene afetaram as decisões de #emph[design] finais de
projeto.

No @cap-desenvolvimento, apresentamos em detalhes qual é a sintaxe proposta, quais são as restrições
que impusemos e casos de borda que encontramos, bem como cada versão adotada antes da final. Também
mostramos como a implementação foi feita no compilador, detalhamos quais partes da arquitetura foram
alteradas e quais foram as dificuldades que enfrentamos.

No @cap-resultados, trazemos alguns exemplos de código cuja representação se tornou mais expressiva
com a nova funcionalidade. Fazemos medições de #emph[benchmarks], comparamos com outras
linguagens, em particular com LuaJIT e Lua.

No @cap-conclusao, apresentamos quais foram as conclusões finais a que chegamos, o que teríamos
feito de forma diferente, quais decisões iniciais foram acertadas para nosso caso de uso, e quais
não foram. Também falamos sobre possíveis melhorias futuras e quais possibilidades a implementação
de tipos de união abre para futuros trabalhos.
