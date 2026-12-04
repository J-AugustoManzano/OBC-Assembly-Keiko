MODULE c08ex01 0xFFFFFFFF 0
IMPORT Out 0x66adaa46
ENDHDR

PROC c08ex01.%main 0 0 0

! Escreva "--- Controle de permissoes ---"
CONST 31
GLOBAL c08ex01.%1
GLOBAL Out.String
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0
! Salta linha
GLOBAL Out.Ln
CALL 0

! Permissões: leitura = 1, gravação = 2 e exclusão = 4

! perm := 0
CONST 0
STGW c08ex01.perm

! Escreva "Permissoes iniciais ......: " .. perm
CONST 29
GLOBAL c08ex01.%2
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex01.perm
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Concede a leitura: perm := perm .ou. 1
LDGW c08ex01.perm
CONST 1
BITOR
STGW c08ex01.perm

! Escreva "Apos conceder leitura ....: " .. perm
CONST 29
GLOBAL c08ex01.%3
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex01.perm
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Concede a gravação: perm := perm .ou. 2
LDGW c08ex01.perm
CONST 2
BITOR
STGW c08ex01.perm

! Escreva "Apos conceder gravacao ...: " .. perm
CONST 29
GLOBAL c08ex01.%4
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex01.perm
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Remove a gravação: perm := perm .e. (.nao. 2)
LDGW c08ex01.perm
CONST 2
BITNOT
BITAND
STGW c08ex01.perm

! Escreva "Apos remover gravacao ....: " .. perm
CONST 29
GLOBAL c08ex01.%5
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex01.perm
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Alterna a exclusão: perm := perm .xou. 4
LDGW c08ex01.perm
CONST 4
BITXOR
STGW c08ex01.perm

! Escreva "Apos alternar exclusao ...: " .. perm
CONST 29
GLOBAL c08ex01.%6
GLOBAL Out.String
CALL 2
CONST 0
LDGW c08ex01.perm
GLOBAL Out.Int
CALL 2
! Salta linha
GLOBAL Out.Ln
CALL 0

! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Pode ler ...: "
CONST 15
GLOBAL c08ex01.%7
GLOBAL Out.String
CALL 2

! Se (perm .e. 1) <> 0 Então
LDGW c08ex01.perm
CONST 1
BITAND
JEQZ SEM_LEITURA

! Escreva "SIM"
CONST 4
GLOBAL c08ex01.%8
GLOBAL Out.String
CALL 2
JUMP FIM_LEITURA

LABEL SEM_LEITURA

! Escreva "NAO"
CONST 4
GLOBAL c08ex01.%9
GLOBAL Out.String
CALL 2

LABEL FIM_LEITURA
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Pode gravar: "
CONST 14
GLOBAL c08ex01.%10
GLOBAL Out.String
CALL 2

! Se (perm .e. 2) <> 0 Então
LDGW c08ex01.perm
CONST 2
BITAND
JEQZ SEM_GRAVACAO

! Escreva "SIM"
CONST 4
GLOBAL c08ex01.%8
GLOBAL Out.String
CALL 2
JUMP FIM_GRAVACAO

LABEL SEM_GRAVACAO

! Escreva "NAO"
CONST 4
GLOBAL c08ex01.%9
GLOBAL Out.String
CALL 2

LABEL FIM_GRAVACAO
! Salta linha
GLOBAL Out.Ln
CALL 0

! Escreva "Pode excluir: "
CONST 15
GLOBAL c08ex01.%11
GLOBAL Out.String
CALL 2

! Se (perm .e. 4) <> 0 Então
LDGW c08ex01.perm
CONST 4
BITAND
JEQZ SEM_EXCLUSAO

! Escreva "SIM"
CONST 4
GLOBAL c08ex01.%8
GLOBAL Out.String
CALL 2
JUMP FIM_EXCLUSAO

LABEL SEM_EXCLUSAO

! Escreva "NAO"
CONST 4
GLOBAL c08ex01.%9
GLOBAL Out.String
CALL 2

LABEL FIM_EXCLUSAO
! Salta linha
GLOBAL Out.Ln
CALL 0

RETURN
END

! Variável global
GLOVAR c08ex01.perm 4

! Texto "--- Controle de permissoes ---"
DEFINE c08ex01.%1
STRING 2D2D2D20436F6E74726F6C65206465207065726D6973736F6573202D2D2D00

! Texto "Permissoes iniciais ......: "
DEFINE c08ex01.%2
STRING 5065726D6973736F657320696E696369616973202E2E2E2E2E2E3A2000

! Texto "Apos conceder leitura ....: "
DEFINE c08ex01.%3
STRING 41706F7320636F6E6365646572206C656974757261202E2E2E2E3A2000

! Texto "Apos conceder gravacao ...: "
DEFINE c08ex01.%4
STRING 41706F7320636F6E636564657220677261766163616F202E2E2E3A2000

! Texto "Apos remover gravacao ....: "
DEFINE c08ex01.%5
STRING 41706F732072656D6F76657220677261766163616F202E2E2E2E3A2000

! Texto "Apos alternar exclusao ...: "
DEFINE c08ex01.%6
STRING 41706F7320616C7465726E6172206578636C7573616F202E2E2E3A2000

! Texto "Pode ler ...: "
DEFINE c08ex01.%7
STRING 506F6465206C6572202E2E2E3A2000

! Texto "SIM"
DEFINE c08ex01.%8
STRING 53494D00

! Texto "NAO"
DEFINE c08ex01.%9
STRING 4E414F00

! Texto "Pode gravar: "
DEFINE c08ex01.%10
STRING 506F6465206772617661723A2000

! Texto "Pode excluir: "
DEFINE c08ex01.%11
STRING 506F6465206578636C7569723A2000
