MODULE c08ex03 0xFFFFFFFF 0
IMPORT In  0x1d6e8955
IMPORT Out 0x190c339a
ENDHDR

PROC c08ex03.%main 0 0 0

! Escreva "Preco unitario (centavos) ..: "
CONST 31
GLOBAL c08ex03.%1
GLOBAL Out.String
CALL 2

! Leia preco
GLOBAL c08ex03.preco
GLOBAL In.Int
CALL 1

! Escreva "Quantidade vendida .........: "
CONST 31
GLOBAL c08ex03.%2
GLOBAL Out.String
CALL 2

! Leia qtd
GLOBAL c08ex03.qtd
GLOBAL In.Int
CALL 1

! Escreva "Faturamento acumulado ......: "
CONST 31
GLOBAL c08ex03.%3
GLOBAL Out.String
CALL 2

! Leia acum (inteiro de 64 bits)
GLOBAL c08ex03.acum
GLOBAL In.LongInt
CALL 1

! Salta linha
GLOBAL Out.Ln
CALL 0

! t32 := preco * qtd (cálculo com 32 bits)
LDGW c08ex03.preco
LDGW c08ex03.qtd
TIMES
STGW c08ex03.t32

! t64 := preco * qtd (cálculo com 64 bits)
LDGW c08ex03.preco
CONVNQ
LDGW c08ex03.qtd
CONVNQ
QTIMES
STGQ c08ex03.t64

! geral := acum + t64
LDGQ c08ex03.acum
LDGQ c08ex03.t64
QPLUS
STGQ c08ex03.geral

! reais := geral DIV 100
LDGQ c08ex03.geral
QCONST 100
QDIV
STGQ c08ex03.reais

! cent := geral MOD 100
LDGQ c08ex03.geral
QCONST 100
QMOD
STGQ c08ex03.cent

! Escreva "Total com 32 bits ..: " .. t32
CONST 23
GLOBAL c08ex03.%4
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex03.t32
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Total com 64 bits ..: " .. t64
CONST 23
GLOBAL c08ex03.%5
GLOBAL Out.String
CALL 2
CONST 0
LDGQ c08ex03.t64
GLOBAL Out.LongInt
CALL 3
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Total geral ........: " .. geral
CONST 23
GLOBAL c08ex03.%6
GLOBAL Out.String
CALL 2
CONST 0
LDGQ c08ex03.geral
GLOBAL Out.LongInt
CALL 3
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Em reais ...........: " .. reais
CONST 23
GLOBAL c08ex03.%7
GLOBAL Out.String
CALL 2
CONST 0
LDGQ c08ex03.reais
GLOBAL Out.LongInt
CALL 3
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Centavos ..........: " .. cent
CONST 22
GLOBAL c08ex03.%8
GLOBAL Out.String
CALL 2
CONST 0
LDGQ c08ex03.cent
GLOBAL Out.LongInt
CALL 3
! Salta linha
GLOBAL Out.Ln
CALL 0

RETURN
END

! Variáveis globais
GLOVAR c08ex03.preco 4
GLOVAR c08ex03.qtd 4
GLOVAR c08ex03.acum 8
GLOVAR c08ex03.t32 4
GLOVAR c08ex03.t64 8
GLOVAR c08ex03.geral 8
GLOVAR c08ex03.reais 8
GLOVAR c08ex03.cent 8

! Texto "Preco unitario (centavos) ..: "
DEFINE c08ex03.%1
STRING 507265636F20756E69746172696F202863656E7461766F7329202E2E3A2000

! Texto "Quantidade vendida .........: "
DEFINE c08ex03.%2
STRING 5175616E7469646164652076656E64696461202E2E2E2E2E2E2E2E2E3A2000

! Texto "Faturamento acumulado ......: "
DEFINE c08ex03.%3
STRING 4661747572616D656E746F206163756D756C61646F202E2E2E2E2E2E3A2000

! Texto "Total com 32 bits ..: "
DEFINE c08ex03.%4
STRING 546F74616C20636F6D2033322062697473202E2E3A2000

! Texto "Total com 64 bits ..: "
DEFINE c08ex03.%5
STRING 546F74616C20636F6D2036342062697473202E2E3A2000

! Texto "Total geral ........: "
DEFINE c08ex03.%6
STRING 546F74616C20676572616C202E2E2E2E2E2E2E2E3A2000

! Texto "Em reais ...........: "
DEFINE c08ex03.%7
STRING 456D207265616973202E2E2E2E2E2E2E2E2E2E2E3A2000

! Texto "Centavos ..........: "
DEFINE c08ex03.%8
STRING 43656E7461766F73202E2E2E2E2E2E2E2E2E2E3A2000
