#import "../ufrj.typ": *
// TODO acabar isso ?
#resumo(palavras-chave:
("Tipagem Gradual","Sistemas de Tipos","Tipos de União","Compiladores"))[
  Tipos em linguagens de programação são ferramentas de extrema utilidade. Concedem aos
  programadores maior expressividade e maior confiança de que seus programas estão corretos.
  Sistemas de tipos são extensíveis de diversas formas, e uma das extensões que provê mais ganho de
  explicitude é a adição de tipos de união. Com eles, é possível representar uma série de
  objetos úteis em programas reais com maior facilidade e corretude. Pallene é uma linguagem irmã de
  Lua com tipagem estática que tem como objetivo ser utilizada em um contexto de #emph[scripting],
  sendo usada para escrever as partes do programa que necessitem de maior desempenho. Um dos
  compromissos que a linguagem tem é o de ter o mesmo comportamento de Lua caso sejam apagadas as
  anotações de tipos. Neste trabalho, descrevemos uma abordagem para a implementação dessa extensão
  do sistema de tipos em Pallene, levando em conta os compromissos de projeto e de desempenho
  necessários para a adoção da funcionalidade em produção.
]
