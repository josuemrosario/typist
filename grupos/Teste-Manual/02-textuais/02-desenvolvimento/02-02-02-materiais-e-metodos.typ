#import "../../tcc.typ": citacao-longa, figura, tabela, nota, codigo

= Materiais e métodos

== Requisitos do projeto

Os requisitos foram levantados em duas reuniões com os professores do
curso e com o técnico do laboratório, em agosto de 2026. O @quadro-requisitos
resume o resultado.

#tabela(
  table(
    columns: (auto, 1fr, auto),
    align: (center, left, center),
    [Código], [Requisito], [Prioridade],
    [R1], [Ensaiar corpos de prova de até 20 mm de diâmetro], [Essencial],
    [R2], [Registrar força e deslocamento automaticamente], [Essencial],
    [R3], [Custo total inferior a R\$ 3.000,00], [Desejável],
    [R4], [Exportar os dados para planilha eletrônica], [Desejável],
  ),
  [Requisitos levantados para a bancada didática],
  fonte: [Elaborado pelos autores, 2026.],
  tipo: [Quadro],
) <quadro-requisitos>

== Construção da bancada

A estrutura foi montada com perfis de alumínio de 40 mm por 40 mm,
fixados por cantoneiras. O esforço é aplicado por um fuso trapezoidal
acionado por motor de passo, e a força é medida por uma célula de carga
do tipo S. A @fig-bancada mostra a configuração adotada.

#figura(
  "imagens/bancada.svg",
  [Bancada didática de ensaios de tração],
  fonte: [Elaborada pelos autores, 2026.],
) <fig-bancada>

== Procedimento de ensaio

Foram ensaiados cinco corpos de prova de aço ABNT 1020, com três
repetições cada, a 2 mm/min e aquisição de 10 Hz. A @tab-forcas resume as
forças obtidas.

#tabela(
  table(
    columns: (auto, auto, auto, auto),
    align: (center, center, center, center),
    stroke: (x, y) => (
      left: none,
      right: none,
      top: if y == 0 { 1pt } else if y == 1 { 0.5pt } else { 0pt },
      bottom: 0pt,
    ),
    table.header(
      [Corpo de prova],
      [Escoamento (kN)],
      [Força máxima (kN)],
      [Erro máximo (%)],
    ),
    [1], [8,9], [9,8], [2,3],
    [2], [9,1], [10,1], [2,0],
    [3], [8,8], [9,7], [3,1],
    [4], [9,0], [10,0], [2,6],
    [5], [8,7], [9,6], [2,8],
    table.hline(stroke: 1pt),
  ),
  [Forças de escoamento e máxima obtidas na bancada],
  fonte: [Elaborada pelos autores, 2026.],
) <tab-forcas>

O @cod-leitura mostra a função que lê a célula de carga e aplica a
calibração obtida com as massas padrão, devolvendo a média de dez leituras.
No texto, o comando `Serial.println(valor);` aparece em linha, como
exemplo de uso.

#codigo(
  legenda: [Leitura da célula de carga],
  fonte: [Elaborado pelos autores, 2026.],
  rotulo: "cod-leitura",
)[
```cpp
#include <Arduino.h>

const int PINO_CELULA = A0;

float lerCelula(int pino) {
  long soma = 0;
  for (int i = 0; i < 10; i++) {
    soma += analogRead(pino);
    delay(10);
  }
  return soma / 10.0;
}
```
]

O registro contínuo usa o laço abaixo, que grava tempo e força no cartão
SD e repete a operação a cada 100 ms. O @cod-registro mostra o trecho
completo; ele é longo de propósito, para conferir a quebra entre páginas.

#codigo(
  legenda: [Registro contínuo no cartão SD],
  fonte: [Elaborado pelos autores, 2026.],
  rotulo: "cod-registro",
)[
```cpp
#include <Arduino.h>
#include <SD.h>

const int PINO_CELULA = A0;
const int PINO_SD = 10;
File arquivo;

void setup() {
  Serial.begin(9600);
  pinMode(PINO_SD, OUTPUT);
  if (!SD.begin(PINO_SD)) {
    Serial.println("Falha no cartao SD");
    return;
  }
  arquivo = SD.open("ensaio.csv", FILE_WRITE);
  if (arquivo) {
    arquivo.println("tempo,forca");
  }
}

void loop() {
  static unsigned long inicio = millis();
  float forca = lerCelula(PINO_CELULA);
  unsigned long tempo = millis() - inicio;
  if (arquivo) {
    arquivo.print(tempo);
    arquivo.print(",");
    arquivo.println(forca);
    arquivo.flush();
  }
  Serial.print(tempo);
  Serial.print(" ms: ");
  Serial.println(forca);
  delay(100);
}
```
]