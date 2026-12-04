MODULE c09ex15 0xFFFFFFFF 0
IMPORT Files   0x1fd480ad
IMPORT Out     0x66adaa46
IMPORT Strings 0x373ab110
ENDHDR

! Sub-rotina: LePessoa(arq)
PROC c09ex15.LePessoa 4 0 0x00100001

! Files.Read(arq, tamanho)
CONST 4
LOCAL -4
LDLW 12
GLOBAL Files.Read
CALL 3

! Verifica se tamanho está entre 0 e 40
LDLW -4
CONST 0
CONST 40
JRANGE TAMANHO_OK
ERROR 7 0
LABEL TAMANHO_OK

! Files.Read(arq, nome) com tamanho bytes
LDLW -4
JEQZ SEM_CARACTERES
LDLW -4
GLOBAL c09ex15.nome
LDLW 12
GLOBAL Files.Read
CALL 3

LABEL SEM_CARACTERES

! nome[tamanho] := 0X
CONST 0
GLOBAL c09ex15.nome
LDLW -4
STIC

! Files.Read(arq, idade)
CONST 2
GLOBAL c09ex15.idade
LDLW 12
GLOBAL Files.Read
CALL 3

RETURN
END

PROC c09ex15.%main 0 0 0

! arq := Files.Open("EXEMPLO07.BIN", "rb")
CONST 3
GLOBAL c09ex15.%1
CONST 14
GLOBAL c09ex15.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex15.arq

! Se arq = NIL Então
LDGW c09ex15.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex15.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Escreva "RELATORIO DE REGISTROS DE DADOS PESSOAIS"
CONST 41
GLOBAL c09ex15.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Nome                                         Idade"
CONST 51
GLOBAL c09ex15.%5
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! Enquanto .nao. Files.Eof(arq) Faça
LABEL ENQUANTO
LDGW c09ex15.arq
GLOBAL Files.Eof
CALLW 1
JNEQZ FIM_ENQUANTO

! LePessoa(arq)
LDGW c09ex15.arq
GLOBAL c09ex15.LePessoa
CALL 1

! Escreva nome
CONST 41
GLOBAL c09ex15.nome
GLOBAL Out.String
CALL 2

! i := Strings.Length(nome)
CONST 41
GLOBAL c09ex15.nome
GLOBAL Strings.Length
CALLW 2
STGW c09ex15.i

! Enquanto i < 41 Faça (completa a coluna com espaços)
LABEL ENQUANTO_ESPACOS
LDGW c09ex15.i
CONST 41
JGEQ FIM_ESPACOS

! Escreva " "
CONST 32
ALIGNC
GLOBAL Out.Char
CALL 1

! i := i + 1
LDGW c09ex15.i
INC
STGW c09ex15.i

! Volta ao início do laço
JUMP ENQUANTO_ESPACOS

LABEL FIM_ESPACOS

! Escreva idade
CONST 9
LDGS c09ex15.idade
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Volta ao início do laço
JUMP ENQUANTO

LABEL FIM_ENQUANTO

! Files.Close(arq)
LDGW c09ex15.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex15.arq 4
GLOVAR c09ex15.nome 41
GLOVAR c09ex15.idade 2
GLOVAR c09ex15.i 4

! Mapa de ponteiros das variáveis globais
DEFINE c09ex15.%gcmap
WORD GC_POINTER
WORD c09ex15.arq
WORD GC_END

! Texto "rb"
DEFINE c09ex15.%1
STRING 726200

! Texto "EXEMPLO07.BIN"
DEFINE c09ex15.%2
STRING 4558454D504C4F30372E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex15.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "RELATORIO DE REGISTROS DE DADOS PESSOAIS"
DEFINE c09ex15.%4
STRING 52454C41544F52494F20444520524547495354524F53204445204441444F5320504553534F41495300

! Texto "Nome                                         Idade"
DEFINE c09ex15.%5
STRING 4E6F6D652020202020202020202020202020202020202020202020202020202020202020202020202020202020496461646500
