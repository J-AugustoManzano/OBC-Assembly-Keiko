MODULE c09ex03 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex03.%main 0 0 0

! arq := Files.Open("EXEMPLO1.TXT", "r")
CONST 2
GLOBAL c09ex03.%1
CONST 13
GLOBAL c09ex03.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex03.arq

! Se arq = NIL Então
LDGW c09ex03.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex03.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Enquanto .nao. Files.Eof(arq) Faça
LABEL ENQUANTO
LDGW c09ex03.arq
GLOBAL Files.Eof
CALLW 1
JNEQZ FIM_ENQUANTO

! Files.ReadChar(arq, caractere)
GLOBAL c09ex03.caractere
LDGW c09ex03.arq
GLOBAL Files.ReadChar
CALL 2

! Escreva caractere
LDGC c09ex03.caractere
ALIGNC
GLOBAL Out.Char
CALL 1

! Volta ao início do laço
JUMP ENQUANTO

LABEL FIM_ENQUANTO

! Files.Close(arq)
LDGW c09ex03.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex03.arq 4
GLOVAR c09ex03.caractere 1

! Mapa de ponteiros das variáveis globais
DEFINE c09ex03.%gcmap
WORD GC_POINTER
WORD c09ex03.arq
WORD GC_END

! Texto "r"
DEFINE c09ex03.%1
STRING 7200

! Texto "EXEMPLO1.TXT"
DEFINE c09ex03.%2
STRING 4558454D504C4F312E54585400

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex03.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00
