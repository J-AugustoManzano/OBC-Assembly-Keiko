MODULE c09ex08 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex08.%main 0 0 0

! arq := Files.Open("EXEMPLO4.BIN", "rb")
CONST 3
GLOBAL c09ex08.%1
CONST 13
GLOBAL c09ex08.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex08.arq

! Se arq = NIL Então o arquivo não existe
LDGW c09ex08.arq
JNEQZ ARQUIVO_EXISTE

! Escreva "O arquivo nao existe, criando..."
CONST 33
GLOBAL c09ex08.%3
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! arq := Files.Open("EXEMPLO4.BIN", "wb")
CONST 3
GLOBAL c09ex08.%4
CONST 13
GLOBAL c09ex08.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex08.arq

! Se arq = NIL Então
LDGW c09ex08.arq
JNEQZ ARQUIVO_CRIADO

! Escreva "Erro ao criar o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex08.%5
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

JUMP FIM_SE

LABEL ARQUIVO_CRIADO

! Escreva "Arquivo criado com sucesso!"
CONST 28
GLOBAL c09ex08.%6
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Files.Close(arq)
LDGW c09ex08.arq
GLOBAL Files.Close
CALL 1

JUMP FIM_SE

LABEL ARQUIVO_EXISTE

! Escreva "O arquivo ja existe."
CONST 21
GLOBAL c09ex08.%7
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Files.Close(arq)
LDGW c09ex08.arq
GLOBAL Files.Close
CALL 1

LABEL FIM_SE

RETURN
END

! Variável global
GLOVAR c09ex08.arq 4

! Mapa de ponteiros das variáveis globais
DEFINE c09ex08.%gcmap
WORD GC_POINTER
WORD c09ex08.arq
WORD GC_END

! Texto "rb"
DEFINE c09ex08.%1
STRING 726200

! Texto "EXEMPLO4.BIN"
DEFINE c09ex08.%2
STRING 4558454D504C4F342E42494E00

! Texto "O arquivo nao existe, criando..."
DEFINE c09ex08.%3
STRING 4F206172717569766F206E616F206578697374652C20637269616E646F2E2E2E00

! Texto "wb"
DEFINE c09ex08.%4
STRING 776200

! Texto "Erro ao criar o arquivo."
DEFINE c09ex08.%5
STRING 4572726F20616F206372696172206F206172717569766F2E00

! Texto "Arquivo criado com sucesso!"
DEFINE c09ex08.%6
STRING 4172717569766F2063726961646F20636F6D207375636573736F2100

! Texto "O arquivo ja existe."
DEFINE c09ex08.%7
STRING 4F206172717569766F206A61206578697374652E00
