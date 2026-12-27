# 0002. Tokens e dono dos dados no aparelho

Data: 27/12/2026. Situação: aceita.

## Contexto

A API usa token de acesso de 15 minutos e refresh token de uso único. Reapresentar um refresh token revoga a sessão. O aparelho pode ter registros ainda não enviados quando a sessão termina, e pode trocar de pessoa.

## Decisão

- Os tokens ficam no Keychain ou protegidos pelo Android Keystore, fora do banco.
- Chamadas simultâneas compartilham uma única renovação, e o par novo é gravado antes do uso.
- O vencimento é contado pelo relógio do aparelho a partir da duração do token, para tolerar relógio errado.
- O banco guarda o identificador do dono. Sessão encerrada pela API mantém os dados; sair, excluir a conta ou entrar com outra pessoa os apaga.
- Resposta que chega depois da saída é descartada.

## Consequências

- Registros pendentes sobrevivem a uma sessão vencida.
- O Keychain sobrevive à desinstalação no iOS. Uma sessão sem dono no banco é apagada na abertura.
- O backup do Android fica desligado, porque restauraria dados sem a chave que protege os tokens.
