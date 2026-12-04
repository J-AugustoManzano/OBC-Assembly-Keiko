MODULE c08ex08 0xFFFFFFFF 0
IMPORT In  0x5d1e568e
IMPORT Out 0x66adaa46
ENDHDR

! Função: Imposto(x) => x * taxa DIV 100 (aninhada em Fatura)
PROC c08ex08.Fatura.Imposto 4 0 0

! Salva o link estático no frame
SAVELINK

! x * taxa, com taxa lida no frame de Fatura
LDLW 12
LDLW -4
LDNW 16
TIMES

! DIV 100
CONST 100
DIV

! Retorna o resultado
RETURN
END

! Função: Fatura(valor, taxa) => valor + Imposto(valor)
PROC c08ex08.Fatura 0 0 0

! valor
LDLW 12

! Imposto(valor)
LDLW 12
LOCAL 0
STATLINK
GLOBAL c08ex08.Fatura.Imposto
CALLW 1

! valor + Imposto(valor)
PLUS

! Retorna o resultado
RETURN
END

PROC c08ex08.%main 0 0 0

! Escreva "Valor da compra (centavos) ..: "
CONST 32
GLOBAL c08ex08.%1
GLOBAL Out.String
CALL 2

! Leia valor
GLOBAL c08ex08.valor
GLOBAL In.Int
CALL 1

! Escreva "Taxa de imposto (%) .........: "
CONST 32
GLOBAL c08ex08.%2
GLOBAL Out.String
CALL 2

! Leia taxa
GLOBAL c08ex08.taxa
GLOBAL In.Int
CALL 1

! total := Fatura(valor, taxa)
LDGW c08ex08.taxa
LDGW c08ex08.valor
GLOBAL c08ex08.Fatura
CALLW 2
STGW c08ex08.total

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Total com imposto (centavos) ..: " .. total
CONST 34
GLOBAL c08ex08.%3
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex08.total
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

RETURN
END

! Variáveis globais
GLOVAR c08ex08.valor 4
GLOVAR c08ex08.taxa 4
GLOVAR c08ex08.total 4

! Texto "Valor da compra (centavos) ..: "
DEFINE c08ex08.%1
STRING 56616C6F7220646120636F6D707261202863656E7461766F7329202E2E3A2000

! Texto "Taxa de imposto (%) .........: "
DEFINE c08ex08.%2
STRING 5461786120646520696D706F73746F20282529202E2E2E2E2E2E2E2E2E3A2000

! Texto "Total com imposto (centavos) ..: "
DEFINE c08ex08.%3
STRING 546F74616C20636F6D20696D706F73746F202863656E7461766F7329202E2E3A2000
