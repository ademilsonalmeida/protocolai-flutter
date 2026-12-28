# Protocolaí Flutter

Aplicativo Android e iOS para o consumidor brasileiro registrar atendimentos na hora, mesmo sem internet, e ser avisado dos prazos do decreto do SAC. Consome a [Protocolaí API](../../../protocolai-api).

<p align="center">
  <img src="docs/images/demo.gif" width="270" alt="Em modo avião, a pessoa registra uma reclamação e ela fica aguardando envio. A conexão volta, a reclamação é enviada e os prazos aparecem. No fim, o dossiê em PDF é compartilhado." />
  <img src="docs/images/reclamacao.webp" width="270" alt="Prazos de uma reclamação: um vencido e os demais em andamento, cada um com uma régua e a base legal." />
  <img src="docs/images/prazos-escuro.webp" width="270" alt="Agenda de prazos no tema escuro." />
</p>

O registro da animação foi feito em modo avião e enviado quando a conexão voltou. As telas são do emulador Android e usam dados fictícios.

## O que faz

- **Registro sem conexão** de reclamações e contatos, enviado sozinho quando a internet volta.
- **Agenda de prazos** vencidos e a vencer, com a base legal de cada um.
- **Lembretes no aparelho**, opcionais, às 9h da véspera e do dia seguinte ao vencimento.
- **Provas** pela câmera, galeria ou arquivos, enviadas sem recompressão, com SHA-256 visível.
- **Dossiê em PDF** pela folha de compartilhamento. Não é petição nem orientação jurídica.
- **Leitura de print com IA**, opcional e com consentimento: sugere os dados para você conferir.

## Como executar

Requisitos: Docker, `openssl`, Flutter 3.47.2, um emulador Android ou simulador iOS e o repositório `protocolai-api` em uma pasta ao lado desta.

```bash
../protocolai-api/scripts/create-env.sh
docker compose --project-directory ../protocolai-api up --build --detach --wait
flutter run
```

Em desenvolvimento, o aplicativo procura a API na porta 8080 do computador. Para outro endereço:

```bash
flutter run --dart-define=API_URL=https://api.example.com
```

Só `https://` é aceito fora de `localhost`, `127.0.0.1` e `10.0.2.2`. Um build de release exige `API_URL`:

```bash
flutter build apk --release --dart-define=API_URL=https://api.example.com
```

A versão do Flutter está em `.fvmrc`. Com o [FVM](https://fvm.app), use `fvm flutter` no lugar de `flutter`.

## Testes

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
flutter test integration_test   # emulador ou simulador aberto e API em execução
```

`flutter test` cobre as regras, os repositórios sobre uma API em memória e as telas: fluxos, contraste, área de toque e rótulos nos dois temas, e largura de 360 px com letra a 200%.

O teste de ponta a ponta usa a API, o banco e o armazenamento seguro reais. Só a queda da conexão, a escolha do arquivo, o compartilhamento e o teclado são simulados.

A API aceita 10 chamadas de conta por minuto. Espere um minuto antes de repetir o teste de ponta a ponta.

Depois de mudar um modelo ou uma tabela, gere o código de novo. O resultado é versionado:

```bash
dart run build_runner build
```

## Arquitetura

Segue o [guia oficial de arquitetura do Flutter](https://docs.flutter.dev/app-architecture/guide): MVVM, com repositórios como fonte dos dados.

```text
Tela ──► View model ──► Repositório ──► API
                             │
                             └────────► Banco local, tokens, notificações
```

| Pasta | Responsabilidade |
| --- | --- |
| `lib/ui` | Telas e view models por assunto; componentes comuns em `core`. |
| `lib/domain` | Modelos, datas de Brasília, plano de lembretes e sincronização. |
| `lib/data/repositories` | Regras de acesso a dados, atrás de interfaces. |
| `lib/data/services` | HTTP, banco, armazenamento seguro, arquivos e notificações. |
| `lib/routing`, `lib/config` | Rotas e montagem do aplicativo. |
| `testing` | API em memória e aparelho simulado, usados só nos testes. |

Principais pacotes: `go_router`, `provider`, `drift`, `freezed`, `http`, `flutter_secure_storage`, `flutter_local_notifications` e `material_ui`.

Decisões registradas:

- [Fila local para registrar sem conexão](docs/adr/0001-fila-local-para-registrar-sem-conexao.md)
- [Tokens e dono dos dados no aparelho](docs/adr/0002-tokens-e-dono-dos-dados.md)
- [Lembretes locais](docs/adr/0003-lembretes-locais.md)

## Limitações conhecidas

- A fila só é enviada com o aplicativo aberto.
- Só reclamações e contatos novos são guardados sem conexão. As demais ações exigem internet.
- Os lembretes seguem a última agenda recebida. Uma mudança feita em outro aparelho só vale depois de abrir o aplicativo.
- A cópia local não é cifrada pelo aplicativo; ela depende da proteção do sistema.
- Se a resposta de uma renovação de sessão se perder, a API encerra a sessão e é preciso entrar de novo. O que está no aparelho permanece.
- A leitura de prints foi testada só com respostas simuladas.
- `flutter_local_notifications` está fixado em 22.3.3, porque a série 23 exige o Android SDK 37, que o Gradle deste Flutter não reconhece.
- O release usa a chave de debug. Publicar em loja exige uma chave própria.

## Design

Linguagem visual inspirada no kit "App Mobile", publicado na Figma Community, com os mesmos nomes e valores de cor dos clientes web e MAUI. O verde do kit foi escurecido onde há texto, para atender ao contraste do WCAG 2.2 AA. O tema escuro foi criado para este projeto.

## Licença

Código sob a licença [MIT](LICENSE). As fontes [Inter](assets/fonts/OFL-Inter.txt) e [Atkinson Hyperlegible Mono](assets/fonts/OFL-Mono.txt) seguem a SIL Open Font License.
