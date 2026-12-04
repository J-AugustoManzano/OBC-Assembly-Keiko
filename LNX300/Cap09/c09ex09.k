MODULE c09ex09 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT In    0x5d1e568e
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex09.%main 0 0 0

! arq := Files.Open("EXEMPLO5.BIN", "ab")
CONST 3
GLOBAL c09ex09.%1
CONST 13
GLOBAL c09ex09.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex09.arq

! Se arq = NIL Então
LDGW c09ex09.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex09.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Escreva "CADASTRO SEQUENCIAL DE VALORES"
CONST 31
GLOBAL c09ex09.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

LABEL REPITA
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Entre um valor: "
CONST 17
GLOBAL c09ex09.%5
GLOBAL Out.String
CALL 2

! Leia valor
GLOBAL c09ex09.valor
GLOBAL In.Int
CALL 1

! Files.Write(arq, valor)
CONST 4
GLOBAL c09ex09.valor
LDGW c09ex09.arq
GLOBAL Files.Write
CALL 3

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Deseja continuar? [S] para sim: "
CONST 33
GLOBAL c09ex09.%6
GLOBAL Out.String
CALL 2

! Leia resposta
GLOBAL c09ex09.resposta
GLOBAL In.Char
CALL 1

! Limpeza do buffer do teclado
LABEL LIMPA_BUFFER
GLOBAL c09ex09.buffer
GLOBAL In.Char
CALL 1
LDGC c09ex09.buffer
CONST 10
JNEQ LIMPA_BUFFER

! Se (resposta = 'S') .ou. (resposta = 's') Então volta ao início
LDGC c09ex09.resposta
CONST 83
JEQ REPITA
LDGC c09ex09.resposta
CONST 115
JEQ REPITA

! Files.Close(arq)
LDGW c09ex09.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex09.arq 4
GLOVAR c09ex09.valor 4
GLOVAR c09ex09.resposta 1
GLOVAR c09ex09.buffer 1

! Mapa de ponteiros das variáveis globais
DEFINE c09ex09.%gcmap
WORD GC_POINTER
WORD c09ex09.arq
WORD GC_END

! Texto "ab"
DEFINE c09ex09.%1
STRING 616200

! Texto "EXEMPLO5.BIN"
DEFINE c09ex09.%2
STRING 4558454D504C4F352E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex09.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "CADASTRO SEQUENCIAL DE VALORES"
DEFINE c09ex09.%4
STRING 434144415354524F2053455155454E4349414C2044452056414C4F52455300

! Texto "Entre um valor: "
DEFINE c09ex09.%5
STRING 456E74726520756D2076616C6F723A2000

! Texto "Deseja continuar? [S] para sim: "
DEFINE c09ex09.%6
STRING 446573656A6120636F6E74696E7561723F205B535D20706172612073696D3A2000
