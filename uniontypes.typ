#set document(
    author: "Lucas Pimentel"
)
#set page(
    paper: "a4",
    margin: (x: 80pt, y:40pt),
)

#set raw(
    syntaxes: "pallene.sublime-syntax",
    theme: "pallene.tmTheme"
)

#show raw.where(block:true): it => {
    pad(left:20pt,it)
}

#set text(
    size: 10pt
)

= Uniontypes em Pallene

== Resumo
Para representar uniontypes em Pallene, vamos utilizar uma sintaxe parecida com
a presente em Teal.

```pallene
local maybe_number : integer | nil = 10
    -- exemplo simples

local nullable_string : string? = nil
    -- açúcar sintático para string | nil

local function parseInt(text : string) : integer | string
    -- retorna uma string em caso de erro
```

Também introduzimos uma nova keyword `is`, como a que existe no Teal. A usamos
para verificar o tipo de uma variável em runtime:
```pallene
if some_var is integer then
    -- [...]
end
```

Para usar um valor de um tipo de união, é necessário desempacotá-lo antes. Com
isso, incentivamos o padrão de código abaixo:

```pallene
local res = parseInt("ops")

if res is integer then
    local x  = res as integer
    -- [...]
elseif res is string then
    local err = res as string
    print(err)
end
```
== Detalhes

=== União de listas
Há alguns detalhes e considerações que devemos ter em mente. Primeiramente, nem
todos os tipos atualmente existentes em Pallene podem ser facilmente inseridos
dentro de um uniontype. Considere:
```pallene
local some_list : {integer} | {string} = {}
```
Nesse caso, não temos como saber o tipo de `some_list`. Uma solução possível
para esse problema é proibir uniontypes de terem mais de um tipo de lista. Dessa
forma, sempre sabemos o tipo de uma variável que tem uma lista em sua união de
tipos. Há outras soluções, como considerar a lista vazia como tendo um tipo
especial e implicitamente fazer:
```pallene
local some_list : {integer} | {string}
-- É açúcar para:
-- local some_list : {integer} | {string} | {}
```
O problema dessa segunda versão é que ela complica alguns padrões de código
comuns, por exemplo:
```pallene
function foo(list : {integer} | {string})
    if list is {integer} then
        -- [...]
    end
end
local xs : {integer} = {} -- desaçucara para {integer} | {}
foo(xs) -- não entra no if, pois o tipo de xs é implicitamente {}
```
A não ser que eu encontre uma boa solução para esse problema, vou optar pela
versão na qual proibimos união de listas diferentes.

=== Tradução para Lua e União de Funções
Um dos compromissos que temos com o Pallene é que qualquer programa escrito em
Pallene tenha uma versão em Lua na qual só apagamos as anotações de tipos e seu
funcionamento permanece igual. Com a nova keyword `is`, esse compromisso começa
a enfrentar algumas dificuldades. Para tipos que existem em Lua, podemos usar a
função `type` ou `math.type` para decidir o tipo em runtime. O problema
principal é quando temos tipos definidos no Pallene, com typealias e records.
Nesses casos, a função `type` retorna apenas "userdata". Até é possível saber o
tipo por baixo do userdata em Lua, mas temos que descobrir como. Sabemos isso
pois, quando usamos `print` em alguma variável do tipo "userdata" ele mostra seu
tipo original. Mas mesmo que resolvamos para esses casos, ainda há o problema
de saber os tipos de funções que poderiam estar dentro de uniontypes:
```pallene
local callback : () -> integer | nil
if callback is () -> integer then
    -- [...]
end
```
Nesses casos, não temos nenhum jeito de saber os tipos de retorno, nem quantos
argumentos a função retorna ou recebe. Uma solução possível é proibir lambdas
em uniontypes. Isso resolveria completamente o problema. Apesar disso, talvez
seja possível permitir funções em uniontypes a partir de algum outro artifício.
Podemos trocar a notação de tipos no caso do is para aceitar alguma outra
keyword específica para funções. A ideia natural é usar `function`, porém temos
que tomar cuidado pois isso acarretaria uma mudança grande na nossa gramática.
Além disso, usar uma notação diferente para o tipo de uma função em um lambda e em
uma checagem com `is` parece arbitrário demais.

=== Açúcar sintático em "if var is type"
Existe uma alternativa possível: obrigar o programador a usar o padrão de
código de fazer um downcast da variável logo após uma checagem de tipo. Podemos
fazer um açúcar sintático da seguinte forma:
```pallene
if var is integer then
    -- [...]
end

-- transformamos em:

if var is integer then
    var : integer = var as integer
    -- [...]
end
```
Essa estratégia sempre funciona se a variável for uma constante. Apesar disso, caso var
seja alterada dentro do bloco if, temos que novamente verificar se o seu
tipo ainda é o esperado, então é mais difícil gerar código eficiente. Além
disso, temos que escrever o valor que está na variável inteira na variável que
foi shadowed, pois ela pode estar sendo lida em alguma função chamada dentro do
bloco. A solução mais fácil, e a que eu estou inclinado a adotar, é de usar o
padrão de código de forma explícita, sem açúcar sintático. Dessa forma, o
programador tem total controle sobre como ele quer que o seu programa se
comporte e não escondemos nenhuma informação dele.

=== O que fazer com "is typealias"
Considere o seguinte código:
```pallene
typealias myflt = float

local x1 : float = 10.0
local x2 : myflt = 5.0

if x1 is myflt then
    -- [...]
end

if x2 is float then
    --- [...]
end
```
Nesse caso, existe uma escolha a ser feita. Outras linguagens de programação
optam por não diferenciar esses tipos. Eu acredito que seja a melhor opção.

// === Tipos Recursivos
// Apesar de tipos recursivos serem uma funcionalidade à parte, a existência de
// uniontypes junto de tipos recursivos nos permitiria implementar diversos
// programas novos, por exemplo:
// ```pallene
// record LinkedList
//     val : any
//     next : LinkedList ?
// end
// ```
