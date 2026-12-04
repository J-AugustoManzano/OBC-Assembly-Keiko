MODULE c09ex02 0xFFFFFFFF 0
IMPORT Files 0x53fde76e
IMPORT In    0x1d6e8955
IMPORT Out   0x190c339a
ENDHDR

PROC c09ex02.%main 0 0 0

! arq := Files.Open("EXEMPLO1.TXT", "a")
CONST 2
GLOBAL c09ex02.%1
CONST 13
GLOBAL c09ex02.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex02.arq

! Se arq = NIL Então
LDGW c09ex02.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex02.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Escreva "Informe uma mensagem"
CONST 21
GLOBAL c09ex02.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "--> "
CONST 5
GLOBAL c09ex02.%5
GLOBAL Out.String
CALL 2

! Leia mensagem
CONST 81
GLOBAL c09ex02.mensagem
GLOBAL In.Line
CALL 2

! Files.WriteString(arq, mensagem)
CONST 81
GLOBAL c09ex02.mensagem
LDGW c09ex02.arq
GLOBAL Files.WriteString
CALL 3

! Files.WriteLn(arq)
LDGW c09ex02.arq
GLOBAL Files.WriteLn
CALL 1

! Files.Close(arq)
LDGW c09ex02.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex02.arq 4
GLOVAR c09ex02.mensagem 81

! Mapa de ponteiros das variáveis globais
DEFINE c09ex02.%gcmap
WORD GC_POINTER
WORD c09ex02.arq
WORD GC_END

! Texto "a"
DEFINE c09ex02.%1
STRING 6100

! Texto "EXEMPLO1.TXT"
DEFINE c09ex02.%2
STRING 4558454D504C4F312E54585400

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex02.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "Informe uma mensagem"
DEFINE c09ex02.%4
STRING 496E666F726D6520756D61206D656E736167656D00

! Texto "--> "
DEFINE c09ex02.%5
STRING 2D2D3E2000
