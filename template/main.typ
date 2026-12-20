// TCC - DCC/UFRJ. Preencha os dados abaixo e escreva em `capitulos/`.
// Compilar: typst compile main.typ      Acompanhar ao vivo: typst watch main.typ

#import "ufrj.typ": *

#show: ufrj-tcc.with(
  titulo: "Título do trabalho de conclusão de curso",
  subtitulo: "Subtítulo, se houver", // ou none
  autores: ("Nome Completo do Aluno 1", "Nome Completo do Aluno 2"),
  orientador: "Prof. Nome do Orientador",
  rotulo-orientador: "Orientador", // ou "Orientadora"
  coorientador: "Profa. Nome da Coorientadora", // ou none
  rotulo-coorientador: "Coorientadora", // ou "Coorientador"
  grau: "Bacharel", // ou "Bacharela"
  ano: 2026,
  // unidade: "Instituto de Computação",
  // fonte: "Times New Roman",
  // frente-verso: true,
)

// ---------------------------- Pré-textuais ----------------------------------
// Para tirar um elemento opcional, apague ou comente a linha dele.

#capa()
#folha-rosto()
#ficha-catalografica()
#folha-aprovacao(banca: (
  (nome: "Nome do Orientador", titulacao: "Titulação", instituicao: "Instituição"),
  (nome: "Nome do Membro 1", titulacao: "Titulação", instituicao: "Instituição"),
  (nome: "Nome do Membro 2", titulacao: "Titulação", instituicao: "Instituição"),
))
#include "pre-textuais/dedicatoria.typ" // opcional
#include "pre-textuais/agradecimentos.typ" // opcional
#include "pre-textuais/epigrafe.typ" // opcional
#include "pre-textuais/resumo.typ"
#include "pre-textuais/abstract.typ"
// As quatro listas abaixo são automáticas e somem quando estão vazias
#lista-ilustracoes()
#lista-codigos()
#lista-tabelas()
#lista-quadros()
#include "pre-textuais/siglas.typ" // opcional
#include "pre-textuais/simbolos.typ" // opcional
#sumario()

// ------------------------------- Textuais -----------------------------------

#include "capitulos/1-introducao.typ"
#include "capitulos/2-fundamentacao.typ"
#include "capitulos/3-desenvolvimento.typ"
#include "capitulos/4-resultados.typ"
#include "capitulos/5-conclusao.typ"

// ----------------------------- Pós-textuais ---------------------------------

#referencias(read("pos-textuais/referencias.bib"))
#include "pos-textuais/glossario.typ" // opcional
#include "pos-textuais/apendices.typ" // opcional
#include "pos-textuais/anexos.typ" // opcional
