MODULE c09ex13 0xFFFFFFFF 0
IMPORT Files 0x1fd480ad
IMPORT Out   0x66adaa46
ENDHDR

PROC c09ex13.%main 0 0 0

! arq := Files.Open("EXEMPLO6.BIN", "rb")
CONST 3
GLOBAL c09ex13.%1
CONST 13
GLOBAL c09ex13.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex13.arq

! Se arq = NIL Então
LDGW c09ex13.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex13.%3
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
LDGW c09ex13.arq
GLOBAL Files.Eof
CALLW 1
JNEQZ FIM_ENQUANTO

! Files.Read(arq, tamanho)
CONST 4
GLOBAL c09ex13.tamanho
LDGW c09ex13.arq
GLOBAL Files.Read
CALL 3

! Verifica se tamanho está entre 0 e 255
LDGW c09ex13.tamanho
CONST 0
CONST 255
JRANGE TAMANHO_OK
ERROR 7 0
LABEL TAMANHO_OK

! Files.Read(arq, mensagem) com tamanho bytes
LDGW c09ex13.tamanho
JEQZ SEM_CARACTERES
LDGW c09ex13.tamanho
GLOBAL c09ex13.mensagem
LDGW c09ex13.arq
GLOBAL Files.Read
CALL 3

LABEL SEM_CARACTERES

! mensagem[tamanho] := 0X
CONST 0
GLOBAL c09ex13.mensagem
LDGW c09ex13.tamanho
STIC

! Escreva "Mensagem: " .. mensagem
CONST 11
GLOBAL c09ex13.%4
GLOBAL Out.String
CALL 2
CONST 256
GLOBAL c09ex13.mensagem
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Volta ao início do laço
JUMP ENQUANTO

LABEL FIM_ENQUANTO

! Files.Close(arq)
LDGW c09ex13.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex13.arq 4
GLOVAR c09ex13.tamanho 4
GLOVAR c09ex13.mensagem 256

! Mapa de ponteiros das variáveis globais
DEFINE c09ex13.%gcmap
WORD GC_POINTER
WORD c09ex13.arq
WORD GC_END

! Texto "rb"
DEFINE c09ex13.%1
STRING 726200

! Texto "EXEMPLO6.BIN"
DEFINE c09ex13.%2
STRING 4558454D504C4F362E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex13.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "Mensagem: "
DEFINE c09ex13.%4
STRING 4D656E736167656D3A2000
