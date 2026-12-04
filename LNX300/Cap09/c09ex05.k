MODULE c09ex05 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex05.%main 0 0 0

! arq := Files.Open("EXEMPLO2.BIN", "rb")
CONST 3
GLOBAL c09ex05.%1
CONST 13
GLOBAL c09ex05.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex05.arq

! Se arq = NIL Então
LDGW c09ex05.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex05.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Escreva "Apresentacao de 5 valores numericos:"
CONST 37
GLOBAL c09ex05.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! Files.Read(arq, num)
CONST 20
GLOBAL c09ex05.num
LDGW c09ex05.arq
GLOBAL Files.Read
CALL 3

! Para i de 0 Até 4 Faça
CONST 0
STGW c09ex05.i
LABEL INICIO_PARA
LDGW c09ex05.i
CONST 4
JGT FIM_PARA

! Escreva "Valor cadastrado " .. i + 1 .. ": " .. num[i]
CONST 18
GLOBAL c09ex05.%5
GLOBAL Out.String
CALL 2
CONST 0
LDGW c09ex05.i
INC
GLOBAL Out.Int
CALL 2
CONST 3
GLOBAL c09ex05.%6
GLOBAL Out.String
CALL 2
CONST 2
CONST 8
GLOBAL c09ex05.num
LDGW c09ex05.i
DUP 0
CONST 0
CONST 4
JRANGE INDICE_OK_1
ERROR 7 0
LABEL INDICE_OK_1
LDIF
CONVFD
GLOBAL Out.Fixed
CALL 4
! Salta linha
GLOBAL Out.Ln
CALL 0

! i := i + 1
LDGW c09ex05.i
INC
STGW c09ex05.i

! Volta ao início do laço
JUMP INICIO_PARA

LABEL FIM_PARA

! Files.Close(arq)
LDGW c09ex05.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex05.arq 4
GLOVAR c09ex05.num 20
GLOVAR c09ex05.i 4

! Mapa de ponteiros das variáveis globais
DEFINE c09ex05.%gcmap
WORD GC_POINTER
WORD c09ex05.arq
WORD GC_END

! Texto "rb"
DEFINE c09ex05.%1
STRING 726200

! Texto "EXEMPLO2.BIN"
DEFINE c09ex05.%2
STRING 4558454D504C4F322E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex05.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "Apresentacao de 5 valores numericos:"
DEFINE c09ex05.%4
STRING 4170726573656E746163616F20646520352076616C6F726573206E756D657269636F733A00

! Texto "Valor cadastrado "
DEFINE c09ex05.%5
STRING 56616C6F72206361646173747261646F2000

! Texto ": "
DEFINE c09ex05.%6
STRING 3A2000
