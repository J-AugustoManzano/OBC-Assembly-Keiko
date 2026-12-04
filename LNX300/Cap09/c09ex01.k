MODULE c09ex01 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex01.%main 0 0 0

! arq := Files.Open("EXEMPLO1.TXT", "w")
CONST 2
GLOBAL c09ex01.%1
CONST 13
GLOBAL c09ex01.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex01.arq

! Se arq = NIL Então
LDGW c09ex01.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao criar o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex01.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Escreva "Arquivo criado com sucesso."
CONST 28
GLOBAL c09ex01.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Files.Close(arq)
LDGW c09ex01.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variável global
GLOVAR c09ex01.arq 4

! Mapa de ponteiros das variáveis globais
DEFINE c09ex01.%gcmap
WORD GC_POINTER
WORD c09ex01.arq
WORD GC_END

! Texto "w"
DEFINE c09ex01.%1
STRING 7700

! Texto "EXEMPLO1.TXT"
DEFINE c09ex01.%2
STRING 4558454D504C4F312E54585400

! Texto "Erro ao criar o arquivo."
DEFINE c09ex01.%3
STRING 4572726F20616F206372696172206F206172717569766F2E00

! Texto "Arquivo criado com sucesso."
DEFINE c09ex01.%4
STRING 4172717569766F2063726961646F20636F6D207375636573736F2E00
