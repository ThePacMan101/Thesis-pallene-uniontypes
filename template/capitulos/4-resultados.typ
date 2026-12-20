#import "../ufrj.typ": *

= Resultados <cap-resultados>

== Equações

As equações são numeradas por capítulo:

$ T(n) = 2 T(n / 2) + Theta(n) $ <eq-recorrencia>

A solução da @eq-recorrencia é $T(n) = Theta(n log n)$.

== Códigos

O @cod-c e o @cod-python são exemplos de código-fonte.

#codigo(legenda: [Soma dos elementos de um vetor em C])[
  ```c
  #include <stdio.h>

  int main(void) {
      int v[] = {1, 2, 3, 4};
      int soma = 0;

      for (int i = 0; i < 4; i++) {
          soma += v[i];  // acumula o elemento atual
      }

      printf("Soma: %d\n", soma);
      return 0;
  }
  ```
] <cod-c>

#codigo(legenda: [Busca binária em Python])[
  ```python
  def busca_binaria(v, x):
      """Devolve o índice de x em v (ordenado) ou -1."""
      esq, dir = 0, len(v) - 1
      while esq <= dir:
          meio = (esq + dir) // 2
          if v[meio] == x:
              return meio
          if v[meio] < x:
              esq = meio + 1
          else:
              dir = meio - 1
      return -1
  ```
] <cod-python>
