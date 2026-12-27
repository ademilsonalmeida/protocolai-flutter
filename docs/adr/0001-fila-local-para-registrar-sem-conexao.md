# 0001. Fila local para registrar sem conexão

Data: 27/12/2026. Situação: aceita.

## Contexto

O protocolo é ditado durante a ligação, às vezes sem internet. Perder ou duplicar esse registro invalida a principal utilidade do aplicativo.

## Decisão

Reclamações e contatos novos são gravados primeiro em uma fila no banco local e enviados em ordem. O identificador nasce no aparelho, e a API devolve o item existente quando recebe o mesmo de novo.

Falta de conexão, erro 5xx e limite de chamadas mantêm a fila. Outra recusa marca o item, segura os registros da mesma reclamação e libera os demais.

Mudanças em reclamações já enviadas não entram na fila: elas dependem do estado atual na API, e resolver conflitos depois seria mais confuso do que pedir conexão na hora.

## Consequências

- Uma resposta perdida não duplica o registro.
- Os prazos só aparecem depois do envio, porque quem os calcula é a API.
- A fila só anda com o aplicativo aberto.
