MODULE c08ex04 0xFFFFFFFF 0
IMPORT In  0x5d1e568e
IMPORT Out 0x66adaa46
ENDHDR

PROC c08ex04.%main 0 0 0

! Escreva "Capital inicial .......: "
CONST 26
GLOBAL c08ex04.%1
GLOBAL Out.String
CALL 2

! Leia capital
GLOBAL c08ex04.capital
GLOBAL In.LongReal
CALL 1

! Escreva "Taxa mensal (%) ........: "
CONST 27
GLOBAL c08ex04.%2
GLOBAL Out.String
CALL 2

! Leia taxa
GLOBAL c08ex04.taxa
GLOBAL In.LongReal
CALL 1

! Escreva "Quantidade de meses ....: "
CONST 27
GLOBAL c08ex04.%3
GLOBAL Out.String
CALL 2

! Leia meses
GLOBAL c08ex04.meses
GLOBAL In.Int
CALL 1

! Salta linha
GLOBAL Out.Ln
CALL 0

! fator := 1 + taxa / 100
DCONST 1.0
LDGD c08ex04.taxa
DCONST 100.0
DDIV
DPLUS
STGD c08ex04.fator

! montante := capital
LDGD c08ex04.capital
STGD c08ex04.montante

! Para i de 1 Até meses Faça
CONST 1
STGW c08ex04.i
LABEL INICIO_MESES
LDGW c08ex04.i
LDGW c08ex04.meses
JGT FIM_MESES

! montante := montante * fator
LDGD c08ex04.montante
LDGD c08ex04.fator
DTIMES
STGD c08ex04.montante

! Escreva "Mes " .. i .. ": " .. montante
CONST 5
GLOBAL c08ex04.%4
GLOBAL Out.String
CALL 2
CONST 2
LDGW c08ex04.i
GLOBAL Out.Int
CALL 2
CONST 3
GLOBAL c08ex04.%5
GLOBAL Out.String
CALL 2
CONST 2
CONST 12
LDGD c08ex04.montante
GLOBAL Out.Fixed
CALL 4
! Salta linha
GLOBAL Out.Ln
CALL 0

! i := i + 1
LDGW c08ex04.i
INC
STGW c08ex04.i

! Volta ao início do laço
JUMP INICIO_MESES

LABEL FIM_MESES

RETURN
END

! Variáveis globais
GLOVAR c08ex04.capital 8
GLOVAR c08ex04.taxa 8
GLOVAR c08ex04.fator 8
GLOVAR c08ex04.montante 8
GLOVAR c08ex04.meses 4
GLOVAR c08ex04.i 4

! Texto "Capital inicial .......: "
DEFINE c08ex04.%1
STRING 4361706974616C20696E696369616C202E2E2E2E2E2E2E3A2000

! Texto "Taxa mensal (%) ........: "
DEFINE c08ex04.%2
STRING 54617861206D656E73616C20282529202E2E2E2E2E2E2E2E3A2000

! Texto "Quantidade de meses ....: "
DEFINE c08ex04.%3
STRING 5175616E746964616465206465206D65736573202E2E2E2E3A2000

! Texto "Mes "
DEFINE c08ex04.%4
STRING 4D65732000

! Texto ": "
DEFINE c08ex04.%5
STRING 3A2000
