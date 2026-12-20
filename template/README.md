# TCC DCC/UFRJ em Typst

- **Dados do trabalho e ordem dos elementos:** `main.typ`. Para remover um elemento opcional, apague a linha dele.
- **Texto:** `pre-textuais/`, `capitulos/` e `pos-textuais/`.
- **Capítulo novo:** comece o arquivo com `#import "../ufrj.typ": *` e inclua-o em `main.typ`.
- **Não precisa mexer:** `ufrj.typ` (formatação).

Capa, sumário, listas, numeração e referências são automáticos.

## Comandos do template

```typst
// Citações (obras em pos-textuais/referencias.bib)
@knuth1984                                         // (Knuth, 1984)
#citar(<knuth1984>, pagina: "97")                  // (Knuth, 1984, p. 97)
#citar-autor(<knuth1984>)                          // Knuth (1984)
#citacao-curta(<knuth1984>, pagina: "97")[texto]   // até 3 linhas
#citacao-longa(<knuth1984>, pagina: "97")[texto]   // mais de 3 linhas
#apud("Sobrenome", 1990, <knuth1984>, 97)          // citação de citação

// Figura, tabela (números) e quadro (texto). `fonte` é obrigatória.
#container(legenda: [...], fonte: [...])[#image("../imagens/x.png")] <fig-x>
#container(legenda: [...], fonte: [...], tipo: "tabela")[#tabela(columns: 2, ...)] <tab-x>
#container(legenda: [...], fonte: [...], tipo: "quadro")[#quadro(columns: 2, ...)] <qua-x>

// Código: bloco ``` normal dentro dos colchetes
#codigo(legenda: [...])[...] <cod-x>

// Em pos-textuais/
#apendice("A", "Título") <ap-a>
#anexo("A", "Título") <an-a>
```

No `.bib`, preencha `address` (cidade) também nos artigos; sem isso sai "[s. l.]".

## Antes de entregar

Em `main.typ`, troque as linhas correspondentes:

```typst
// Ficha gerada em http://fichacatalografica.sibi.ufrj.br/
#ficha-catalografica(image("imagens/ficha.png", width: 14.2cm))
// ou, se o arquivo for uma página A4 inteira:
#ficha-catalografica(pagina-inteira: true, image("imagens/ficha.pdf", width: 100%))

// Folha de aprovação assinada
#folha-aprovacao(digitalizada: image("imagens/aprovacao.pdf", width: 100%))
```

Confirme com a coordenação o nome da unidade: o template usa "Instituto de Computação"; o modelo de 2020 usava "Instituto de Matemática".

---

Adaptado do [Modelo TCC - DCC / UFRJ](https://pt.overleaf.com/latex/templates/modelo-tcc-dcc-slash-ufrj/hnbjwfbqrwgh) ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)), com o pacote [abntyp](https://typst.app/universe/package/abntyp) (MIT). Não oficial.
