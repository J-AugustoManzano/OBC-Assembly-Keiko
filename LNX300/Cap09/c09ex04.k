MODULE c09ex04 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT In    0x5d1e568e
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex04.%main 0 0 0

! arq := Files.Open("EXEMPLO2.BIN", "wb")
CONST 3
GLOBAL c09ex04.%1
CONST 13
GLOBAL c09ex04.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex04.arq

! Se arq = NIL Então
LDGW c09ex04.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex04.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Escreva "Entre 5 valores numericos:"
CONST 27
GLOBAL c09ex04.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! Para i de 0 Até 4 Faça
CONST 0
STGW c09ex04.i
LABEL INICIO_PARA
LDGW c09ex04.i
CONST 4
JGT FIM_PARA

! Escreva "Informe valor " .. i + 1 .. ": "
CONST 15
GLOBAL c09ex04.%5
GLOBAL Out.String
CALL 2
CONST 0
LDGW c09ex04.i
INC
GLOBAL Out.Int
CALL 2
CONST 3
GLOBAL c09ex04.%6
GLOBAL Out.String
CALL 2

! Leia num[i]
GLOBAL c09ex04.num
LDGW c09ex04.i
DUP 0
CONST 0
CONST 4
JRANGE INDICE_OK_1
ERROR 7 0
LABEL INDICE_OK_1
INDEXW
GLOBAL In.Real
CALL 1

! i := i + 1
LDGW c09ex04.i
INC
STGW c09ex04.i

! Volta ao início do laço
JUMP INICIO_PARA

LABEL FIM_PARA

! Files.Write(arq, num)
CONST 20
GLOBAL c09ex04.num
LDGW c09ex04.arq
GLOBAL Files.Write
CALL 3

! Files.Close(arq)
LDGW c09ex04.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex04.arq 4
GLOVAR c09ex04.num 20
GLOVAR c09ex04.i 4

! Mapa de ponteiros das variáveis globais
DEFINE c09ex04.%gcmap
WORD GC_POINTER
WORD c09ex04.arq
WORD GC_END

! Texto "wb"
DEFINE c09ex04.%1
STRING 776200

! Texto "EXEMPLO2.BIN"
DEFINE c09ex04.%2
STRING 4558454D504C4F322E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex04.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "Entre 5 valores numericos:"
DEFINE c09ex04.%4
STRING 456E74726520352076616C6F726573206E756D657269636F733A00

! Texto "Informe valor "
DEFINE c09ex04.%5
STRING 496E666F726D652076616C6F722000

! Texto ": "
DEFINE c09ex04.%6
STRING 3A2000
