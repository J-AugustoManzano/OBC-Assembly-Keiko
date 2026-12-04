MODULE c09ex07 0xFFFFFFFF 0
IMPORT Files 0x53fde76e
IMPORT Out   0x190c339a
ENDHDR

PROC c09ex07.%main 0 0 0

! arq := Files.Open("EXEMPLO4.BIN", "rb")
CONST 3
GLOBAL c09ex07.%1
CONST 13
GLOBAL c09ex07.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex07.arq

! Se arq = NIL Então
LDGW c09ex07.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "O arquivo nao pode ser aberto" em Files.stderr
CONST 30
GLOBAL c09ex07.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

! Escreva "***  arquivo inexistente  ***" em Files.stderr
CONST 30
GLOBAL c09ex07.%4
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

JUMP FIM_SE

LABEL ARQUIVO_ABERTO

! Escreva "*** O arquivo foi aberto ***"
CONST 29
GLOBAL c09ex07.%5
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Files.Close(arq)
LDGW c09ex07.arq
GLOBAL Files.Close
CALL 1

LABEL FIM_SE

RETURN
END

! Variável global
GLOVAR c09ex07.arq 4

! Mapa de ponteiros das variáveis globais
DEFINE c09ex07.%gcmap
WORD GC_POINTER
WORD c09ex07.arq
WORD GC_END

! Texto "rb"
DEFINE c09ex07.%1
STRING 726200

! Texto "EXEMPLO4.BIN"
DEFINE c09ex07.%2
STRING 4558454D504C4F342E42494E00

! Texto "O arquivo nao pode ser aberto"
DEFINE c09ex07.%3
STRING 4F206172717569766F206E616F20706F6465207365722061626572746F00

! Texto "***  arquivo inexistente  ***"
DEFINE c09ex07.%4
STRING 2A2A2A20206172717569766F20696E6578697374656E746520202A2A2A00

! Texto "*** O arquivo foi aberto ***"
DEFINE c09ex07.%5
STRING 2A2A2A204F206172717569766F20666F692061626572746F202A2A2A00
