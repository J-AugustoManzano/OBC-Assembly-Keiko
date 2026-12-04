MODULE c09ex10 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT In    0x5d1e568e
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex10.%main 0 0 0

! arq := Files.Open("EXEMPLO5.BIN", "rb")
CONST 3
GLOBAL c09ex10.%1
CONST 13
GLOBAL c09ex10.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex10.arq

! Se arq = NIL Então
LDGW c09ex10.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex10.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Files.Seek(arq, 0, Files.SeekEnd)
CONST 2
CONST 0
LDGW c09ex10.arq
GLOBAL Files.Seek
CALL 3

! tamarq := Files.Tell(arq)
LDGW c09ex10.arq
GLOBAL Files.Tell
CALLW 1
STGW c09ex10.tamarq

! nrregs := tamarq DIV 4
LDGW c09ex10.tamarq
CONST 4
DIV
STGW c09ex10.nrregs

! Escreva "PESQUISA DIRETA DE VALORES"
CONST 27
GLOBAL c09ex10.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! Se nrregs = 0 Então
LDGW c09ex10.nrregs
JNEQZ TEM_REGISTROS

! Escreva "O arquivo esta vazio."
CONST 22
GLOBAL c09ex10.%5
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

JUMP FIM_CONTAGEM

LABEL TEM_REGISTROS

CONST 18
GLOBAL c09ex10.%6
GLOBAL Out.String
CALL 2
CONST 0
LDGW c09ex10.nrregs
GLOBAL Out.Int
CALL 2

! Se nrregs = 1 Então
LDGW c09ex10.nrregs
CONST 1
JNEQ PLURAL

CONST 11
GLOBAL c09ex10.%7
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

JUMP FIM_CONTAGEM

LABEL PLURAL

CONST 12
GLOBAL c09ex10.%8
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

LABEL FIM_CONTAGEM

LABEL REPITA
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Entre a posicao a ser pesquisada: "
CONST 35
GLOBAL c09ex10.%9
GLOBAL Out.String
CALL 2

! Leia pos
GLOBAL c09ex10.pos
GLOBAL In.Int
CALL 1

! Salta linha
GLOBAL Out.Ln
CALL 0

! Se (pos >= 1) .e. (pos <= nrregs) Então
LDGW c09ex10.pos
CONST 1
JLT POSICAO_INVALIDA
LDGW c09ex10.pos
LDGW c09ex10.nrregs
JGT POSICAO_INVALIDA

! Files.Seek(arq, (pos - 1) * 4, Files.SeekSet)
CONST 0
LDGW c09ex10.pos
DEC
CONST 4
TIMES
LDGW c09ex10.arq
GLOBAL Files.Seek
CALL 3

! Files.Read(arq, valor)
CONST 4
GLOBAL c09ex10.valor
LDGW c09ex10.arq
GLOBAL Files.Read
CALL 3

! Escreva "Valor " .. valor .. " na posicao " .. pos
CONST 7
GLOBAL c09ex10.%10
GLOBAL Out.String
CALL 2
CONST 0
LDGW c09ex10.valor
GLOBAL Out.Int
CALL 2
CONST 13
GLOBAL c09ex10.%11
GLOBAL Out.String
CALL 2
CONST 0
LDGW c09ex10.pos
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

JUMP FIM_SE

LABEL POSICAO_INVALIDA

! Escreva "Posicao informada - invalida." em Files.stderr
CONST 30
GLOBAL c09ex10.%12
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

LABEL FIM_SE

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Deseja continuar? [S] para sim: "
CONST 33
GLOBAL c09ex10.%13
GLOBAL Out.String
CALL 2

! Leia resposta
GLOBAL c09ex10.resposta
GLOBAL In.Char
CALL 1

! Limpeza do buffer do teclado
LABEL LIMPA_BUFFER
GLOBAL c09ex10.buffer
GLOBAL In.Char
CALL 1
LDGC c09ex10.buffer
CONST 10
JNEQ LIMPA_BUFFER

! Se (resposta = 'S') .ou. (resposta = 's') Então volta ao início
LDGC c09ex10.resposta
CONST 83
JEQ REPITA
LDGC c09ex10.resposta
CONST 115
JEQ REPITA

! Files.Close(arq)
LDGW c09ex10.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex10.arq 4
GLOVAR c09ex10.valor 4
GLOVAR c09ex10.pos 4
GLOVAR c09ex10.tamarq 4
GLOVAR c09ex10.nrregs 4
GLOVAR c09ex10.resposta 1
GLOVAR c09ex10.buffer 1

! Mapa de ponteiros das variáveis globais
DEFINE c09ex10.%gcmap
WORD GC_POINTER
WORD c09ex10.arq
WORD GC_END

! Texto "rb"
DEFINE c09ex10.%1
STRING 726200

! Texto "EXEMPLO5.BIN"
DEFINE c09ex10.%2
STRING 4558454D504C4F352E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex10.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "PESQUISA DIRETA DE VALORES"
DEFINE c09ex10.%4
STRING 5045535155495341204449524554412044452056414C4F52455300

! Texto "O arquivo esta vazio."
DEFINE c09ex10.%5
STRING 4F206172717569766F20657374612076617A696F2E00

! Texto "O arquivo possui "
DEFINE c09ex10.%6
STRING 4F206172717569766F20706F737375692000

! Texto " registro."
DEFINE c09ex10.%7
STRING 20726567697374726F2E00

! Texto " registros."
DEFINE c09ex10.%8
STRING 20726567697374726F732E00

! Texto "Entre a posicao a ser pesquisada: "
DEFINE c09ex10.%9
STRING 456E747265206120706F736963616F20612073657220706573717569736164613A2000

! Texto "Valor "
DEFINE c09ex10.%10
STRING 56616C6F722000

! Texto " na posicao "
DEFINE c09ex10.%11
STRING 206E6120706F736963616F2000

! Texto "Posicao informada - invalida."
DEFINE c09ex10.%12
STRING 506F736963616F20696E666F726D616461202D20696E76616C6964612E00

! Texto "Deseja continuar? [S] para sim: "
DEFINE c09ex10.%13
STRING 446573656A6120636F6E74696E7561723F205B535D20706172612073696D3A2000
