MODULE c09ex06 0xFFFFFFFF 0
IMPORT Files 0x53fde76e
IMPORT In    0x1d6e8955
IMPORT Out   0x190c339a
ENDHDR

PROC c09ex06.%main 0 0 0

! Escreva "Entrada de valores"
CONST 19
GLOBAL c09ex06.%1
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! arq := Files.Open("EXEMPLO3.BIN", "a+b")
CONST 4
GLOBAL c09ex06.%2
CONST 13
GLOBAL c09ex06.%3
GLOBAL Files.Open
CALLW 4
STGW c09ex06.arq

! Se arq = NIL Então
LDGW c09ex06.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." "Programa abortado." em Files.stderr
CONST 46
GLOBAL c09ex06.%4
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

LABEL REPITA

! Escreva "Informe um numero inteiro: "
CONST 28
GLOBAL c09ex06.%5
GLOBAL Out.String
CALL 2

! Leia num
GLOBAL c09ex06.num
GLOBAL In.Int
CALL 1

! Files.Write(arq, num)
CONST 4
GLOBAL c09ex06.num
LDGW c09ex06.arq
GLOBAL Files.Write
CALL 3

! Escreva "Deseja continuar? [S] para sim: "
CONST 33
GLOBAL c09ex06.%6
GLOBAL Out.String
CALL 2

! Leia resposta
GLOBAL c09ex06.resposta
GLOBAL In.Char
CALL 1

! Limpeza do buffer do teclado
LABEL LIMPA_BUFFER
GLOBAL c09ex06.buffer
GLOBAL In.Char
CALL 1
LDGC c09ex06.buffer
CONST 10
JNEQ LIMPA_BUFFER

! Se (resposta = 'S/s') Então volta ao início
LDGC c09ex06.resposta
CONST 83
JEQ REPITA
LDGC c09ex06.resposta
CONST 115
JEQ REPITA

! Files.Seek(arq, 0, Files.SeekSet)
CONST 0
CONST 0
LDGW c09ex06.arq
GLOBAL Files.Seek
CALL 3

CONST 21
GLOBAL c09ex06.%7
GLOBAL Out.String
CALL 2

! Enquanto .nao. Files.Eof(arq) Faça
LABEL ENQUANTO
LDGW c09ex06.arq
GLOBAL Files.Eof
CALLW 1
JNEQZ FIM_ENQUANTO

! Files.Read(arq, num)
CONST 4
GLOBAL c09ex06.num
LDGW c09ex06.arq
GLOBAL Files.Read
CALL 3

! Escreva num .. " "
CONST 0
LDGW c09ex06.num
GLOBAL Out.Int
CALL 2
CONST 2
GLOBAL c09ex06.%8
GLOBAL Out.String
CALL 2

! Volta ao início do laço
JUMP ENQUANTO

LABEL FIM_ENQUANTO
! Salta linha
GLOBAL Out.Ln
CALL 0

! Files.Close(arq)
LDGW c09ex06.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex06.arq 4
GLOVAR c09ex06.num 4
GLOVAR c09ex06.resposta 1
GLOVAR c09ex06.buffer 1

! Mapa de ponteiros das variáveis globais
DEFINE c09ex06.%gcmap
WORD GC_POINTER
WORD c09ex06.arq
WORD GC_END

! Texto "Entrada de valores"
DEFINE c09ex06.%1
STRING 456E74726164612064652076616C6F72657300

! Texto "a+b"
DEFINE c09ex06.%2
STRING 612B6200

! Texto "EXEMPLO3.BIN"
DEFINE c09ex06.%3
STRING 4558454D504C4F332E42494E00

! Texto "Erro ao abrir o arquivo." "Programa abortado."
DEFINE c09ex06.%4
STRING 4572726F20616F206162726972206F206172717569766F2E22202250726F6772616D612061626F727461646F2E00

! Texto "Informe um numero inteiro: "
DEFINE c09ex06.%5
STRING 496E666F726D6520756D206E756D65726F20696E746569726F3A2000

! Texto "Deseja continuar? [S] para sim: "
DEFINE c09ex06.%6
STRING 446573656A6120636F6E74696E7561723F205B535D20706172612073696D3A2000

! Texto "Valores no arquivo: "
DEFINE c09ex06.%7
STRING 56616C6F726573206E6F206172717569766F3A2000

! Texto " "
DEFINE c09ex06.%8
STRING 2000
