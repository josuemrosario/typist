// APÊNDICE — elemento opcional, com texto elaborado pelo próprio autor
// (manual, 5.4.3). O título é "APÊNDICE", uma letra maiúscula
// consecutiva, um travessão e o título do apêndice.
// Para ativar, remova o "//" do #include correspondente em _include.typ.
//
// O helper #apendice centraliza o título sem número e o inclui no
// sumário, como o manual pede para os elementos pós-textuais.
//
// Para mais de um apêndice, duplique este arquivo (apendice-b.typ,
// apendice-c.typ, ...) e acrescente um #include por apêndice em
// _include.typ, na ordem das letras.

#import "../tcc.typ": apendice

#apendice([APÊNDICE A - TÍTULO DO APÊNDICE])

Medir o diâmetro do corpo de prova em três posições, com paquímetro de
resolução 0,01 mm, e calcular a área inicial.

Fixar o corpo de prova nas garras e verificar o alinhamento.

Configurar a velocidade em 2 mm/min e a aquisição em 10 Hz.

Iniciar o ensaio e registrar a força até a ruptura.

Edite este texto a partir do arquivo #box[03-pos-textuais\\03-03-apendice.typ]
