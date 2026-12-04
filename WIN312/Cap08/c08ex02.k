MODULE c08ex02 0xFFFFFFFF 0
IMPORT In  0x1d6e8955
IMPORT Out 0x190c339a
ENDHDR

PROC c08ex02.%main 0 0 0

! Escreva "Entre a quantidade de itens ..: "
CONST 33
GLOBAL c08ex02.%1
GLOBAL Out.String
CALL 2

! Leia n
GLOBAL c08ex02.n
GLOBAL In.Int
CALL 1

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Binario (8 bits) ........: "
CONST 28
GLOBAL c08ex02.%2
GLOBAL Out.String
CALL 2

! Para i de 7 Até 0 Passo -1 Faça
CONST 7
STGW c08ex02.i
LABEL INICIO_BITS
LDGW c08ex02.i
JLTZ FIM_BITS

! Escreva (n deslocado i bits à direita) .e. 1
CONST 1
LDGW c08ex02.n
LDGW c08ex02.i
LSR
CONST 1
BITAND
GLOBAL Out.Int
CALL 2

! i := i - 1
LDGW c08ex02.i
DEC
STGW c08ex02.i

! Volta ao início do laço
JUMP INICIO_BITS

LABEL FIM_BITS
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Vezes 8 (LSL 3) .........: " .. (n .desloca esquerda. 3)
CONST 28
GLOBAL c08ex02.%3
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex02.n
CONST 3
LSL
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Dividido por 4 (ASR 2) ..: " .. (n .desloca direita com sinal. 2)
CONST 28
GLOBAL c08ex02.%4
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex02.n
CONST 2
ASR
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Dividido por 4 (LSR 2) ..: " .. (n .desloca direita sem sinal. 2)
CONST 28
GLOBAL c08ex02.%5
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex02.n
CONST 2
LSR
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Girado 1 bit (ROR 1) ....: " .. (n .gira direita. 1)
CONST 28
GLOBAL c08ex02.%6
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex02.n
CONST 1
ROR
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

RETURN
END

! Variáveis globais
GLOVAR c08ex02.n 4
GLOVAR c08ex02.i 4

! Texto "Entre a quantidade de itens ..: "
DEFINE c08ex02.%1
STRING 456E7472652061207175616E746964616465206465206974656E73202E2E3A2000

! Texto "Binario (8 bits) ........: "
DEFINE c08ex02.%2
STRING 42696E6172696F202838206269747329202E2E2E2E2E2E2E2E3A2000

! Texto "Vezes 8 (LSL 3) .........: "
DEFINE c08ex02.%3
STRING 56657A6573203820284C534C203329202E2E2E2E2E2E2E2E2E3A2000

! Texto "Dividido por 4 (ASR 2) ..: "
DEFINE c08ex02.%4
STRING 446976696469646F20706F7220342028415352203229202E2E3A2000

! Texto "Dividido por 4 (LSR 2) ..: "
DEFINE c08ex02.%5
STRING 446976696469646F20706F72203420284C5352203229202E2E3A2000

! Texto "Girado 1 bit (ROR 1) ....: "
DEFINE c08ex02.%6
STRING 47697261646F2031206269742028524F52203129202E2E2E2E3A2000
