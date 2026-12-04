MODULE c08ex06 0xFFFFFFFF 0
IMPORT In  0x5d1e568e
IMPORT Out 0x66adaa46
ENDHDR

PROC c08ex06.%main 0 0 0

! Escreva "--- Cadastro de produto ---"
CONST 28
GLOBAL c08ex06.%1
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! p := NEW(Produto)
CONST 12
GLOBAL c08ex06.Produto
GLOBAL NEW
CALLW 2
STGW c08ex06.p

! Escreva "Codigo do produto .......: "
CONST 28
GLOBAL c08ex06.%2
GLOBAL Out.String
CALL 2

! Leia p.codigo
LDGW c08ex06.p
NCHECK 0
GLOBAL In.Int
CALL 1

! Escreva "Preco (centavos) .........: "
CONST 29
GLOBAL c08ex06.%3
GLOBAL Out.String
CALL 2

! Leia p.preco
LDGW c08ex06.p
NCHECK 0
CONST 4
OFFSET
GLOBAL In.Int
CALL 1

! Escreva "Quantidade em estoque ....: "
CONST 29
GLOBAL c08ex06.%4
GLOBAL Out.String
CALL 2

! Leia p.estoque
LDGW c08ex06.p
NCHECK 0
CONST 8
OFFSET
GLOBAL In.Int
CALL 1

! valor := p.preco * p.estoque
LDGW c08ex06.p
NCHECK 0
LDNW 4
LDGW c08ex06.p
NCHECK 0
LDNW 8
TIMES
STGW c08ex06.valor

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Codigo ...........: " .. p.codigo
CONST 21
GLOBAL c08ex06.%5
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex06.p
NCHECK 0
LOADW
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Preco (centavos) .: " .. p.preco
CONST 21
GLOBAL c08ex06.%6
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex06.p
NCHECK 0
LDNW 4
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Estoque ..........: " .. p.estoque
CONST 21
GLOBAL c08ex06.%7
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex06.p
NCHECK 0
LDNW 8
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Valor em estoque .: " .. valor
CONST 21
GLOBAL c08ex06.%8
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex06.valor
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

RETURN
END

! Variáveis globais
GLOVAR c08ex06.p 4
GLOVAR c08ex06.valor 4

! Mapa de ponteiros das variáveis globais
DEFINE c08ex06.%gcmap
WORD GC_POINTER
WORD c08ex06.p
WORD GC_END

! Descritor do registro Produto
DEFINE c08ex06.Produto
WORD 0
WORD 0
WORD c08ex06.Produto.anc

DEFINE c08ex06.Produto.anc
WORD c08ex06.Produto

! Texto "--- Cadastro de produto ---"
DEFINE c08ex06.%1
STRING 2D2D2D20436164617374726F2064652070726F6475746F202D2D2D00

! Texto "Codigo do produto .......: "
DEFINE c08ex06.%2
STRING 436F6469676F20646F2070726F6475746F202E2E2E2E2E2E2E3A2000

! Texto "Preco (centavos) .........: "
DEFINE c08ex06.%3
STRING 507265636F202863656E7461766F7329202E2E2E2E2E2E2E2E2E3A2000

! Texto "Quantidade em estoque ....: "
DEFINE c08ex06.%4
STRING 5175616E74696461646520656D206573746F717565202E2E2E2E3A2000

! Texto "Codigo ...........: "
DEFINE c08ex06.%5
STRING 436F6469676F202E2E2E2E2E2E2E2E2E2E2E3A2000

! Texto "Preco (centavos) .: "
DEFINE c08ex06.%6
STRING 507265636F202863656E7461766F7329202E3A2000

! Texto "Estoque ..........: "
DEFINE c08ex06.%7
STRING 4573746F717565202E2E2E2E2E2E2E2E2E2E3A2000

! Texto "Valor em estoque .: "
DEFINE c08ex06.%8
STRING 56616C6F7220656D206573746F717565202E3A2000
