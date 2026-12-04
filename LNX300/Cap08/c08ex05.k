MODULE c08ex05 0xFFFFFFFF 0
IMPORT In  0x5d1e568e
IMPORT Out 0x66adaa46
ENDHDR

PROC c08ex05.%main 0 0 0

! Escreva "Total de vendas (reais) ....: "
CONST 31
GLOBAL c08ex05.%1
GLOBAL Out.String
CALL 2

! Leia total
GLOBAL c08ex05.total
GLOBAL In.Int
CALL 1

! Escreva "Quantidade de vendedores ...: "
CONST 31
GLOBAL c08ex05.%2
GLOBAL Out.String
CALL 2

! Leia qtd
GLOBAL c08ex05.qtd
GLOBAL In.Int
CALL 1

! Escreva "Meta de vendas (reais) .....: "
CONST 31
GLOBAL c08ex05.%3
GLOBAL Out.String
CALL 2

! Leia meta
GLOBAL c08ex05.meta
GLOBAL In.Int
CALL 1

! Salta linha
GLOBAL Out.Ln
CALL 0

! media := total DIV qtd (com verificação de divisão por zero)
LDGW c08ex05.total
LDGW c08ex05.qtd
ZCHECK 0
DIV
STGW c08ex05.media

! perc := total * 100 / meta (com verificação de divisão por zero)
LDGW c08ex05.total
CONVNF
FCONST 100.0
FTIMES
LDGW c08ex05.meta
CONVNF
FZCHECK 0
FDIV
STGF c08ex05.perc

! Escreva "Media por vendedor .......: " .. media
CONST 29
GLOBAL c08ex05.%4
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex05.media
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Percentual da meta (%) ....: " .. perc
CONST 30
GLOBAL c08ex05.%5
GLOBAL Out.String
CALL 2
CONST 2
CONST 8
LDGF c08ex05.perc
CONVFD
GLOBAL Out.Fixed
CALL 4
! Salta linha
GLOBAL Out.Ln
CALL 0

RETURN
END

! Variáveis globais
GLOVAR c08ex05.total 4
GLOVAR c08ex05.qtd 4
GLOVAR c08ex05.meta 4
GLOVAR c08ex05.media 4
GLOVAR c08ex05.perc 4

! Texto "Total de vendas (reais) ....: "
DEFINE c08ex05.%1
STRING 546F74616C2064652076656E6461732028726561697329202E2E2E2E3A2000

! Texto "Quantidade de vendedores ...: "
DEFINE c08ex05.%2
STRING 5175616E7469646164652064652076656E6465646F726573202E2E2E3A2000

! Texto "Meta de vendas (reais) .....: "
DEFINE c08ex05.%3
STRING 4D6574612064652076656E6461732028726561697329202E2E2E2E2E3A2000

! Texto "Media por vendedor .......: "
DEFINE c08ex05.%4
STRING 4D6564696120706F722076656E6465646F72202E2E2E2E2E2E2E3A2000

! Texto "Percentual da meta (%) ....: "
DEFINE c08ex05.%5
STRING 50657263656E7475616C206461206D65746120282529202E2E2E2E3A2000
