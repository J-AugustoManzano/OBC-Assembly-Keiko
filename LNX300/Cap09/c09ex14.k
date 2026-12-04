MODULE c09ex14 0xFFFFFFFF 0
IMPORT Files   0x1fd480ad
IMPORT In      0x5d1e568e
IMPORT Out     0x66adaa46
IMPORT Strings 0x373ab110
ENDHDR

! Sub-rotina: GravaPessoa(arq)
PROC c09ex14.GravaPessoa 4 0 0x00100001

! tamanho := Strings.Length(nome)
CONST 41
GLOBAL c09ex14.nome
GLOBAL Strings.Length
CALLW 2
STLW -4

! Files.Write(arq, tamanho)
CONST 4
LOCAL -4
LDLW 12
GLOBAL Files.Write
CALL 3

! Files.Write(arq, nome) com tamanho bytes
LDLW -4
JEQZ SEM_CARACTERES
LDLW -4
GLOBAL c09ex14.nome
LDLW 12
GLOBAL Files.Write
CALL 3

LABEL SEM_CARACTERES

! Files.Write(arq, idade)
CONST 2
GLOBAL c09ex14.idade
LDLW 12
GLOBAL Files.Write
CALL 3

RETURN
END

PROC c09ex14.%main 0 0 0

! arq := Files.Open("EXEMPLO07.BIN", "ab")
CONST 3
GLOBAL c09ex14.%1
CONST 14
GLOBAL c09ex14.%2
GLOBAL Files.Open
CALLW 4
STGW c09ex14.arq

! Se arq = NIL Então
LDGW c09ex14.arq
JNEQZ ARQUIVO_ABERTO

! Escreva "Erro ao abrir o arquivo." em Files.stderr
CONST 25
GLOBAL c09ex14.%3
LDGW Files.stderr
GLOBAL Files.WriteString
CALL 3
! Salta linha em Files.stderr
LDGW Files.stderr
GLOBAL Files.WriteLn
CALL 1

RETURN

LABEL ARQUIVO_ABERTO

! Escreva "CADASTRO DE REGISTRO DE DADOS PESSOAIS"
CONST 39
GLOBAL c09ex14.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

LABEL REPITA
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Entre nome ...: "
CONST 17
GLOBAL c09ex14.%5
GLOBAL Out.String
CALL 2

! Leia nome
CONST 41
GLOBAL c09ex14.nome
GLOBAL In.Line
CALL 2

! Escreva "Entre idade ..: "
CONST 17
GLOBAL c09ex14.%6
GLOBAL Out.String
CALL 2

! Leia valor
GLOBAL c09ex14.valor
GLOBAL In.Int
CALL 1

! idade := valor
LDGW c09ex14.valor
STGS c09ex14.idade

! GravaPessoa(arq)
LDGW c09ex14.arq
GLOBAL c09ex14.GravaPessoa
CALL 1

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Deseja continuar? [S] para sim: "
CONST 33
GLOBAL c09ex14.%7
GLOBAL Out.String
CALL 2

! Leia resposta
GLOBAL c09ex14.resposta
GLOBAL In.Char
CALL 1

! Limpeza do buffer do teclado
LABEL LIMPA_BUFFER
GLOBAL c09ex14.buffer
GLOBAL In.Char
CALL 1
LDGC c09ex14.buffer
CONST 10
JNEQ LIMPA_BUFFER

! Se (resposta = 'S') .ou. (resposta = 's') Então volta ao início
LDGC c09ex14.resposta
CONST 83
JEQ REPITA
LDGC c09ex14.resposta
CONST 115
JEQ REPITA

! Files.Close(arq)
LDGW c09ex14.arq
GLOBAL Files.Close
CALL 1

RETURN
END

! Variáveis globais
GLOVAR c09ex14.arq 4
GLOVAR c09ex14.nome 41
GLOVAR c09ex14.idade 2
GLOVAR c09ex14.valor 4
GLOVAR c09ex14.resposta 1
GLOVAR c09ex14.buffer 1

! Mapa de ponteiros das variáveis globais
DEFINE c09ex14.%gcmap
WORD GC_POINTER
WORD c09ex14.arq
WORD GC_END

! Texto "ab"
DEFINE c09ex14.%1
STRING 616200

! Texto "EXEMPLO07.BIN"
DEFINE c09ex14.%2
STRING 4558454D504C4F30372E42494E00

! Texto "Erro ao abrir o arquivo."
DEFINE c09ex14.%3
STRING 4572726F20616F206162726972206F206172717569766F2E00

! Texto "CADASTRO DE REGISTRO DE DADOS PESSOAIS"
DEFINE c09ex14.%4
STRING 434144415354524F20444520524547495354524F204445204441444F5320504553534F41495300

! Texto "Entre nome ...: "
DEFINE c09ex14.%5
STRING 456E747265206E6F6D65202E2E2E3A2000

! Texto "Entre idade ..: "
DEFINE c09ex14.%6
STRING 456E747265206964616465202E2E3A2000

! Texto "Deseja continuar? [S] para sim: "
DEFINE c09ex14.%7
STRING 446573656A6120636F6E74696E7561723F205B535D20706172612073696D3A2000
