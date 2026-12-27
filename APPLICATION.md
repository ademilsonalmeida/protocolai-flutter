# Contexto da aplicação

## Propósito

O Protocolaí ajuda o consumidor brasileiro a provar que reclamou e a saber quando a empresa descumpriu o prazo. Este é o cliente móvel: registra o atendimento enquanto ele acontece, com ou sem internet, e lembra dos prazos. Regras legais e armazenamento definitivo ficam na Protocolaí API.

## Domínio

Atendimento ao consumidor (SAC) sob os Decretos 11.034/2022 e 13.135/2026.

| Termo | Significado |
| --- | --- |
| Reclamação | Demanda registrada em uma empresa. |
| Contato | Um atendimento, com canal, data e protocolo. |
| Prova | Arquivo anexado, identificado por SHA-256. |
| Prazo | Limite calculado pela API, com a base legal. |
| Dossiê | PDF factual com linha do tempo, prazos e provas. |
| Registro pendente | Reclamação ou contato que ainda está só no aparelho. |

## Responsabilidades

- Guardar registros feitos sem conexão e enviá-los uma única vez.
- Mostrar os últimos dados recebidos quando não há internet.
- Proteger os tokens no armazenamento seguro do sistema.
- Agendar lembretes a partir da agenda da API.
- Converter datas entre o horário de Brasília e o formato da API.

## Limites

- Não calcula prazos nem decide se o decreto se aplica.
- Não envia dados com o aplicativo fechado.
- Não recebe notificações de servidor.
- Não redige petições nem orienta juridicamente.

## Fluxos principais

1. **Registro:** o que a pessoa salva vai para a fila local e aparece na hora. A fila segue em ordem; uma recusa segura só a própria reclamação e pode ser corrigida ou descartada.
2. **Leitura:** as telas observam o banco local. A rede só atualiza o banco.
3. **Mudanças em reclamação enviada:** vão direto à API, que devolve a versão nova. Sem conexão, o formulário continua preenchido.
4. **Sessão:** o token é renovado antes de vencer ou após uma recusa. Sessão encerrada pela API pede nova entrada e mantém os dados; sair os apaga.
5. **Lembretes:** cada agenda recebida substitui os avisos agendados. O toque abre a reclamação.
6. **Leitura de print:** com consentimento, a imagem segue para a API, que consulta a Anthropic. Os dados voltam como sugestão.

## Arquitetura e tecnologia

Flutter com MVVM: views, view models com `ChangeNotifier` e comandos, repositórios atrás de interfaces e serviços sem estado de negócio. Banco local em SQLite com `drift`.

## Sistemas externos

- **Protocolaí API (saída, HTTP):** único destino das chamadas de rede.

## Fontes de referência

Em ordem de precedência: código e testes, configuração, [decisões de arquitetura](docs/adr) e [README](README.md).
