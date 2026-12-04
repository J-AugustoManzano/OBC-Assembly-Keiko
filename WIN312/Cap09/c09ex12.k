MODULE c09ex12 0xFFFFFFFF 0
IMPORT Files   0x53fde76e
IMPORT In      0x1d6e8955
IMPORT Out     0x190c339a
IMPORT Strings 0x4f32d783
ENDHDR

PROC c09ex12.%main 0 0 0

! arq := Files.Open("EXEMPLO6.BIN", "ab")
CONST 3
GLOBAL c09ex12.%1
CONST 13
GLOBAL c09ex12.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex12.arq

! Se arq = NIL Então
LDGW c09ex12.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex12.%3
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
GLOBAL c09ex12.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "--> "
CONST 5
GLOBAL c09ex12.%5
GLOBAL Out.String
CALL 2

! Leia mensagem
CONST 81
GLOBAL c09ex12.mensagem
GLOBAL In.Line
CALL 2

! tamanho := Strings.Length(mensagem)
CONST 81
GLOBAL c09ex12.mensagem
GLOBAL Strings.Length
CALLW 2
STGW c09ex12.tamanho

! Escreve o tamanho da mensagem (4 bytes)
! Files.Write(arq, tamanho)
CONST 4
GLOBAL c09ex12.tamanho
LDGW c09ex12.arq
GLOBAL Files.Write
CALL 3

! Escreve os caracteres da mensagem (tamanho bytes)
LDGW c09ex12.tamanho
JEQZ SEM_CARACTERES
LDGW c09ex12.tamanho
GLOBAL c09ex12.mensagem
LDGW c09ex12.arq
GLOBAL Files.Write
CALL 3

LABEL SEM_CARACTERES

! Files.Close(arq)
LDGW c09ex12.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex12.arq 4
GLOVAR c09ex12.mensagem 81
GLOVAR c09ex12.tamanho 4

! Mapa de ponteiros das variáveis globais
DEFINE c09ex12.%gcmap
WORD GC_POINTER
WORD c09ex12.arq
WORD GC_END

! Texto "ab"
DEFINE c09ex12.%1
STRING 616200

! Texto "EXEMPLO6.BIN"
DEFINE c09ex12.%2
STRING 4558454D504C4F362E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex12.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "Informe uma mensagem"
DEFINE c09ex12.%4
STRING 496E666F726D6520756D61206D656E736167656D00

! Texto "--> "
DEFINE c09ex12.%5
STRING 2D2D3E2000
