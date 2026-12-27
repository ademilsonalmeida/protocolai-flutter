# 0003. Lembretes locais

Data: 27/12/2026. Situação: aceita.

## Contexto

A API oferece a agenda de prazos, mas não envia notificações. Um serviço de push exigiria guardar identificadores de aparelho e depender de um fornecedor.

## Decisão

O aplicativo agenda notificações locais a cada agenda recebida, trocando todas as anteriores. São no máximo 60, as mais próximas, porque o iOS guarda 64. O Android usa o modo inexato, sem pedir permissão de alarme exato.

Os lembretes começam desligados, e a permissão só é pedida quando a pessoa os ativa. O texto cita a empresa e o tipo de prazo, nunca o protocolo ou a descrição.

## Consequências

- Funcionam sem internet e sem dados em terceiros.
- O aviso pode atrasar alguns minutos no Android.
- Uma mudança feita em outro aparelho só vale depois de abrir o aplicativo neste.
