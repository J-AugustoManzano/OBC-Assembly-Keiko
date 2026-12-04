MODULE c08ex07 0xFFFFFFFF 0
IMPORT In  0x5d1e568e
IMPORT Out 0x66adaa46
ENDHDR

PROC c08ex07.%main 0 0 0

! Escreva "--- Cadastro de pedidos ---"
CONST 28
GLOBAL c08ex07.%1
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! lista := NIL
CONST 0
STGW c08ex07.lista

LABEL INICIO_LEITURA

! Escreva "Numero do pedido (0 encerra) ..: "
CONST 34
GLOBAL c08ex07.%2
GLOBAL Out.String
CALL 2

! Leia num
GLOBAL c08ex07.num
GLOBAL In.Int
CALL 1

! Se num = 0 Então encerra a leitura
LDGW c08ex07.num
JEQZ FIM_LEITURA

! Escreva "Valor do pedido (centavos) ....: "
CONST 34
GLOBAL c08ex07.%3
GLOBAL Out.String
CALL 2

! Leia valor
GLOBAL c08ex07.valor
GLOBAL In.Int
CALL 1

! novo := NEW(Pedido)
CONST 12
GLOBAL c08ex07.Pedido
GLOBAL NEW
CALLW 2
STGW c08ex07.novo

! novo.numero := num
LDGW c08ex07.num
LDGW c08ex07.novo
NCHECK 0
STOREW

! novo.valor := valor
LDGW c08ex07.valor
LDGW c08ex07.novo
NCHECK 0
STNW 4

! novo.prox := lista
LDGW c08ex07.lista
LDGW c08ex07.novo
NCHECK 0
STNW 8

! lista := novo
LDGW c08ex07.novo
STGW c08ex07.lista

! Volta ao início da leitura
JUMP INICIO_LEITURA

LABEL FIM_LEITURA

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "--- Pedidos cadastrados ---"
CONST 28
GLOBAL c08ex07.%4
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! atual := lista
LDGW c08ex07.lista
STGW c08ex07.atual

! total := 0
CONST 0
STGW c08ex07.total

LABEL INICIO_PERCURSO

! Se atual = NIL Então encerra o percurso
LDGW c08ex07.atual
JEQZ FIM_PERCURSO

! Escreva "Pedido " .. atual.numero .. " - " .. atual.valor
CONST 8
GLOBAL c08ex07.%5
GLOBAL Out.String
CALL 2
CONST 4
LDGW c08ex07.atual
NCHECK 0
LOADW
GLOBAL Out.Int
CALL 2
CONST 4
GLOBAL c08ex07.%6
GLOBAL Out.String
CALL 2
CONST 8
LDGW c08ex07.atual
NCHECK 0
LDNW 4
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! total := total + atual.valor
LDGW c08ex07.total
LDGW c08ex07.atual
NCHECK 0
LDNW 4
PLUS
STGW c08ex07.total

! atual := atual.prox
LDGW c08ex07.atual
NCHECK 0
LDNW 8
STGW c08ex07.atual

! Volta ao início do percurso
JUMP INICIO_PERCURSO

LABEL FIM_PERCURSO

! Escreva "Total dos pedidos ..: " .. total
CONST 23
GLOBAL c08ex07.%7
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex07.total
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

RETURN
END

! Variáveis globais
GLOVAR c08ex07.lista 4
GLOVAR c08ex07.novo 4
GLOVAR c08ex07.atual 4
GLOVAR c08ex07.num 4
GLOVAR c08ex07.valor 4
GLOVAR c08ex07.total 4

! Mapa de ponteiros das variáveis globais
DEFINE c08ex07.%gcmap
WORD GC_POINTER
WORD c08ex07.lista
WORD GC_POINTER
WORD c08ex07.novo
WORD GC_POINTER
WORD c08ex07.atual
WORD GC_END

! Descritor do registro Pedido
DEFINE c08ex07.Pedido
WORD 0x00000009
WORD 0
WORD c08ex07.Pedido.anc

DEFINE c08ex07.Pedido.anc
WORD c08ex07.Pedido

! Texto "--- Cadastro de pedidos ---"
DEFINE c08ex07.%1
STRING 2D2D2D20436164617374726F2064652070656469646F73202D2D2D00

! Texto "Numero do pedido (0 encerra) ..: "
DEFINE c08ex07.%2
STRING 4E756D65726F20646F2070656469646F20283020656E636572726129202E2E3A2000

! Texto "Valor do pedido (centavos) ....: "
DEFINE c08ex07.%3
STRING 56616C6F7220646F2070656469646F202863656E7461766F7329202E2E2E2E3A2000

! Texto "--- Pedidos cadastrados ---"
DEFINE c08ex07.%4
STRING 2D2D2D2050656469646F73206361646173747261646F73202D2D2D00

! Texto "Pedido "
DEFINE c08ex07.%5
STRING 50656469646F2000

! Texto " - "
DEFINE c08ex07.%6
STRING 202D2000

! Texto "Total dos pedidos ..: "
DEFINE c08ex07.%7
STRING 546F74616C20646F732070656469646F73202E2E3A2000
