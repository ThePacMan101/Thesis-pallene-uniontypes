// Camada DCC/UFRJ sobre o pacote abntyp (ABNT genérico, licença MIT).
//
// Reproduz o "Modelo TCC - DCC / UFRJ" (LaTeX, CC BY 4.0). Normalmente não é
// preciso editar este arquivo: os dados do trabalho ficam em `main.typ`.
//
// Tudo o que o abntyp oferece também fica disponível ao importar este arquivo.
// As funções abaixo com o mesmo nome substituem as do pacote.

#import "@preview/abntyp:0.8.0": *

#let _dados = state("ufrj-dados", (:))

#let _simples(corpo) = {
  set par(leading: abnt-leading(1), spacing: abnt-leading(1), first-line-indent: 0pt)
  corpo
}

// Página pré-textual avulsa (em frente-verso, começa no anverso)
#let _pagina(corpo) = {
  abre-anverso()
  corpo
  pagebreak()
}

/// Regra principal: `#show: ufrj-tcc.with(titulo: "...", autores: ("...",), ...)`
#let ufrj-tcc(
  titulo: "Título do trabalho",
  subtitulo: none,
  autores: ("Nome Completo",),
  orientador: none,
  rotulo-orientador: "Orientador",
  coorientador: none,
  rotulo-coorientador: "Coorientador",
  universidade: "Universidade Federal do Rio de Janeiro",
  unidade: "Instituto de Computação",
  curso: "Ciência da Computação",
  grau: "Bacharel",
  natureza: auto, // auto = texto padrão do modelo
  cidade: "Rio de Janeiro",
  ano: datetime.today().year(),
  fonte: "New Computer Modern",
  frente-verso: false,
  corpo,
) = {
  // Aceita também `autores: "Nome"` (sem a vírgula da lista de um item)
  let autores = if type(autores) == array { autores } else { (autores,) }
  let natureza = if natureza != auto { natureza } else [
    Trabalho de conclusão de curso de graduação apresentado ao #unidade da
    #universidade como parte dos requisitos para obtenção do grau de #grau em
    #curso.
  ]

  set document(title: titulo, author: autores)

  show: normas-abnt.with(fonte: fonte, frente-verso: frente-verso)

  // Legendas: "Figura 1 – Título", centralizadas
  set figure.caption(separator: [ – ])
  show figure.caption: it => align(center, it)
  show figure.where(kind: "codigo"): set block(breakable: true)
  // Respiro entre o texto e figuras, tabelas, quadros e códigos
  show figure: set block(above: 2em, below: 2em)

  // Referência cruzada a seção primária: "Capítulo 4", como no modelo
  show heading.where(level: 1): set heading(supplement: "Capítulo")

  // Equações numeradas por capítulo: (4.1)
  set math.equation(
    numbering: n => numbering("(1.1)", counter(heading).get().first(), n),
  )
  show heading.where(level: 1): it => {
    if it.numbering != none { counter(math.equation).update(0) }
    it
  }

  _dados.update((
    titulo: titulo,
    subtitulo: subtitulo,
    autores: autores,
    orientador: orientador,
    rotulo-orientador: rotulo-orientador,
    coorientador: coorientador,
    rotulo-coorientador: rotulo-coorientador,
    universidade: universidade,
    unidade: unidade,
    curso: curso,
    natureza: natureza,
    cidade: cidade,
    ano: ano,
  ))

  corpo
}

// ---------------------------------------------------------------------------
// Elementos pré-textuais
// ---------------------------------------------------------------------------

#let _autores(d) = d.autores.map(upper).join(linebreak())

#let _titulo(d) = {
  upper(d.titulo)
  if d.subtitulo != none { linebreak() + d.subtitulo }
}

#let _natureza(d) = align(right, box(width: 8cm, align(left, _simples({
  set par(justify: true)
  d.natureza
}))))

#let _local(d) = [#upper(d.cidade) \ #d.ano]

/// Capa
#let capa() = {
  context {
    let d = _dados.get()
    set align(center)
    set par(first-line-indent: 0pt, justify: false)
    [#upper(d.universidade) \ #upper(d.unidade) \ #upper[Curso de Bacharelado em #d.curso]]
    v(1.2cm)
    _autores(d)
    v(1fr)
    _titulo(d)
    v(1fr)
    _local(d)
    v(1.2cm)
  }
  pagebreak()
}

/// Folha de rosto (a contagem de páginas começa aqui)
#let folha-rosto() = _pagina({
  marcar-folha-rosto()
  context {
    let d = _dados.get()
    set align(center)
    set par(first-line-indent: 0pt, justify: false)
    v(1cm)
    _autores(d)
    v(3cm)
    _titulo(d)
    v(3cm)
    _natureza(d)
    v(3cm)
    align(right, {
      if d.orientador != none [#d.rotulo-orientador: #d.orientador]
      if d.coorientador != none [ \ #d.rotulo-coorientador: #d.coorientador]
    })
    v(1fr)
    _local(d)
    v(1.2cm)
  }
})

/// Ficha catalográfica (verso da folha de rosto; não conta na numeração).
/// - sem argumento: espaço reservado
/// - `#ficha-catalografica(image("imagens/ficha.png", width: 14.2cm))`: só a ficha
/// - `pagina-inteira: true`: o arquivo já é uma página A4 completa
#let ficha-catalografica(pagina-inteira: false, ..args) = {
  let conteudo = args.pos().at(0, default: none)
  if pagina-inteira {
    page(margin: 0pt, header: none, marcar-ficha() + place(top + left, conteudo))
  } else {
    marcar-ficha()
    v(1fr)
    align(center, if conteudo != none { conteudo } else {
      _simples[
        CIP - Catalogação na Publicação \
        #v(0.2em)
        #box(width: 14cm, height: 8cm, stroke: 0.5pt, inset: 1cm, align(horizon)[
          Substitua pela ficha gerada em \
          #link("http://fichacatalografica.sibi.ufrj.br/")
        ])
      ]
    })
    v(1cm)
    pagebreak()
  }
}

/// Folha de aprovação.
/// - banca: lista de `(nome: "...", titulacao: "...", instituicao: "...")`
/// - data: texto da data; sem ela, saem as linhas em branco
/// - digitalizada: depois da defesa, `image("imagens/aprovacao.pdf", width: 100%)`
///   com a página A4 assinada, que substitui a folha inteira
#let folha-aprovacao(banca: (), data: none, digitalizada: none) = {
  if digitalizada != none {
    abre-anverso()
    page(margin: 0pt, header: none, digitalizada)
    return
  }
  _pagina(context {
    let d = _dados.get()
    let traco(largura) = box(width: largura, line(length: 100%, stroke: 0.5pt))
    _simples({
      set par(justify: false)
      v(1fr)
      align(center, _autores(d))
      v(1fr)
      align(center, _titulo(d))
      v(1fr)
      _natureza(d)
      v(1fr)
      if data != none [Aprovado em #data] else [
        Aprovado em #traco(1cm) de #traco(4.5cm) de #traco(2cm)
      ]
      v(1fr)
      [BANCA EXAMINADORA:]
      for membro in banca {
        v(1.6cm, weak: false)
        align(center, block(breakable: false)[
          #line(length: 8cm, stroke: 0.5pt)
          #membro.nome \
          #membro.titulacao (#membro.instituicao)
        ])
      }
      v(1fr)
    })
  })
}

/// Dedicatória
#let dedicatoria(conteudo) = _pagina({
  v(1fr)
  conteudo
  v(1fr)
})

/// Epígrafe: `#epigrafe([Texto da citação.], [Nome do autor])`
#let epigrafe(citacao, autor) = _pagina({
  v(1fr)
  align(right, box(width: 60%, {
    set par(first-line-indent: 0pt, justify: false)
    emph[“#citacao”]
    parbreak()
    strong(autor)
  }))
  v(1.2cm)
})

/// Resumo e abstract: os do abntyp, mas em espaço simples, como pede o modelo
#let _resumo-simples(funcao, ..args) = {
  show par: set par(leading: abnt-leading(1))
  funcao(..args)
}
#let resumo = _resumo-simples.with(resumo)
#let resumo-en = _resumo-simples.with(resumo-en)

// Lista de figuras de um tipo; não sai quando está vazia
#let _lista(titulo, tipo) = context {
  let alvo = figure.where(kind: tipo)
  if query(alvo).len() > 0 {
    _pagina({
      heading(level: 1, numbering: none, outlined: false, bookmarked: true, titulo)
      show outline.entry: it => it.indented([#it.prefix() –], it.inner())
      outline(title: none, target: alvo)
    })
  }
}

#let lista-ilustracoes() = _lista("Lista de ilustrações", image)
#let lista-codigos() = _lista("Lista de códigos", "codigo")
#let lista-tabelas() = _lista("Lista de tabelas", table)
#let lista-quadros() = _lista("Lista de quadros", "quadro")

// ---------------------------------------------------------------------------
// Figuras, tabelas, quadros e códigos
// ---------------------------------------------------------------------------

#let _tipos = (
  imagem: (image, "Figura"),
  tabela: (table, "Tabela"),
  quadro: ("quadro", "Quadro"),
  codigo: ("codigo", "Código"),
)

/// Elemento com legenda acima e fonte abaixo, ambas centralizadas.
/// - tipo: "imagem" (padrão), "tabela", "quadro" ou "codigo"
/// - fonte: obrigatória pela ABNT, mesmo em produção própria; `none` omite
/// - nota: texto opcional depois da fonte
#let container(corpo, legenda: none, fonte: auto, nota: none, tipo: "imagem", ..args) = {
  assert(
    fonte != auto,
    message: "container(): informe a fonte, por exemplo `fonte: [Elaborado pelo autor.]`, ou `fonte: none` para omitir.",
  )
  assert(
    tipo in _tipos,
    message: "container(): tipo deve ser \"imagem\", \"tabela\", \"quadro\" ou \"codigo\".",
  )
  let (especie, suplemento) = _tipos.at(tipo)
  let rodape(rotulo, texto) = if texto != none {
    block(width: 100%, above: 0.8em, below: 0pt, align(center, {
      set text(size: 10pt)
      _simples[#rotulo: #texto]
    }))
  }
  figure(
    {
      set block(above: 0.8em, below: 0.8em)
      _simples(corpo)
      rodape([Fonte], fonte)
      rodape([Nota], nota)
    },
    caption: legenda,
    kind: especie,
    supplement: suplemento,
    ..args,
  )
}

/// Código-fonte com legenda e moldura:
/// #codigo(legenda: [Exemplo em C])[```c ... ```]
/// Para ler de um arquivo: `raw(read("x.c"), lang: "c", block: true)`
#let codigo(corpo, legenda: none, fonte: none, ..args) = container(
  block(width: 100%, stroke: 0.5pt, inset: 10pt, breakable: true, align(left, {
    // O Typst reduz código a 80%: 11,5 pt aqui dão cerca de 9 pt
    set text(size: 11.5pt)
    set par(leading: 0.55em)
    corpo
  })),
  legenda: legenda,
  fonte: fonte,
  tipo: "codigo",
  ..args,
)

// ---------------------------------------------------------------------------
// Elementos pós-textuais
// ---------------------------------------------------------------------------

/// Folha divisória: `#folha-divisoria("Apêndices")`
#let folha-divisoria(titulo) = {
  pagebreak(weak: true)
  _pagina({
    v(1fr)
    align(center, strong(upper(titulo)))
    v(1fr)
  })
}

#let _anexar(rotulo, letra, titulo) = heading(
  level: 1,
  numbering: none,
  supplement: [#rotulo #letra],
)[#rotulo #letra#text(weight: "regular")[ – #titulo]]

/// `#apendice("A", "Título") <ap-a>`: material de autoria própria
#let apendice(letra, titulo) = _anexar("Apêndice", letra, titulo)

/// `#anexo("A", "Título") <an-a>`: material de terceiros
#let anexo(letra, titulo) = _anexar("Anexo", letra, titulo)
