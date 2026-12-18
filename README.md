# Strallo

![Flutter](https://img.shields.io/badge/Flutter-202020?style=flat-square&logo=flutter&logoColor=6CA7FF)
![Dart](https://img.shields.io/badge/Dart-%5E3.14.3-202020?style=flat-square&logo=dart&logoColor=6CA7FF&labelColor=292929)
![Plataforma](https://img.shields.io/badge/Plataforma-Android-202020?style=flat-square&logo=android&logoColor=7BCF9D&labelColor=292929)
![Material 3](https://img.shields.io/badge/UI-Material%203-202020?style=flat-square&logo=materialdesign&logoColor=FF8600&labelColor=292929)
[![Último commit](https://img.shields.io/github/last-commit/DeByel/Strallo?style=flat-square&label=%C3%BAltimo%20commit&color=202020&labelColor=292929)](https://github.com/DeByel/Strallo/commits)

Aplicativo open source de organização pessoal e rotina de estudos desenvolvido em Flutter, com foco em uso offline-first, interface enxuta e modal para agilidade nas tarefas do dia a dia.

## Estado atual

O projeto está na fase inicial de implementação. Atualmente o repositório conta com:

- Tema Material 3 configurado em modo escuro padrão (com suporte a modo claro) e tokens centralizados em `lib/core/theme/`
- Shell de navegação principal em 4 abas (`Hoje`, `Acadêmico`, `Foco`, `Mais`) via `go_router`
- Diretrizes de interface e acessibilidade documentadas em [`design/SKILL.md`](design/SKILL.md)
- Testes iniciais de navegação e escalonamento de fonte (`1.0`, `1.5`, `2.0`) em `test/widget_test.dart`

As camadas de persistência local, notificações e telas de domínio descritas abaixo fazem parte da especificação técnica do projeto e estão em desenvolvimento.

## Escopo funcional

- **Dashboard "Hoje"**: visão direta do que vence no dia, itens atrasados e prioridades imediatas, sem calendário carregado.
- **Captura rápida (Quick Add)**: entrada em `BottomSheet` com parser local simples em `pt_BR` (reconhecimento de termos como *hoje*, *amanhã*, dias da semana e correspondência com áreas/matérias cadastradas), garantindo o salvamento da tarefa mesmo quando nenhuma regra extra é identificada.
- **Áreas de estudo, notas e médias**: cadastro de matérias, cursos, projetos ou temas técnicos, com cálculo de médias e pesos apenas nas áreas configuradas com avaliação.
- **Frequência e faltas**: contador rápido de faltas por matéria para acompanhamento de limite quando aplicável.
- **Revisão espaçada**: agendamento automático de revisões (por exemplo, em 1, 7 e 30 dias) a partir de um assunto estudado.
- **Modo Foco / Pomodoro acoplado**: cronômetro desacoplado da tela atual, que pode ser iniciado a partir de uma tarefa ou área e registra o tempo focado em `study_sessions`, aparecendo de forma discreta enquanto ativo.
- **Hábitos e rotina pessoal**: check-in diário simples, separado das tarefas e das áreas de estudo.
- **Backup e exportação local**: exportação e importação em JSON com preservação de integridade referencial (`subjects` importada antes das tabelas dependentes e escrita com `InsertMode.insertOrReplace`).

## Arquitetura e decisões técnicas

### Stack

- **Interface e roteamento**: Flutter (Dart `^3.14.3`), `material_ui`, `go_router` (com previsão de deep links para notificações e seleção de aba/foco inicial).
- **Gerenciamento de estado**: `flutter_riverpod` sem geração de código, priorizando simplicidade e legibilidade.
- **Persistência local (planejada)**: Drift (SQLite) offline-first, com versionamento explícito via `schemaVersion` e `MigrationStrategy` para preservar os dados do usuário entre atualizações.
- **Notificações e formatação (planejada)**: `flutter_local_notifications`, `timezone` e `intl` (`pt_BR`), utilizando IDs inteiros de 32 bits estáveis e únicos em vez de `hashCode` de strings.
- **Exportação/importação (planejada)**: `file_picker` e `share_plus`.

### Organização e integridade de dados

- **Estrutura feature-first**: separação entre núcleo compartilhado (`lib/core/`) e módulos de funcionalidade (`lib/features/`). Widgets consomem providers; repositórios encapsulam o acesso ao Drift; regras de negócio (cálculo de médias, faltas e revisão espaçada) ficam isoladas em classes Dart puras.
- **Chaves e exclusões no banco**: chaves primárias em `TEXT` (UUID v4). Exclusão de registros pai aplica `CASCADE` em `grades` e `habit_logs`, e `SET NULL` em `tasks`, `reviews` e `study_sessions` ao remover uma área/matéria, evitando perda silenciosa de histórico.

### Design e UX

- **Material 3 flat**: uso de `surfaceContainerLow` e `surfaceContainer`, bordas sutis de `1px` (`outlineVariant`), sem elevação ou gradientes.
- **Paleta contida**: modo escuro como padrão (`#171717` de fundo) com laranja (`#FF8600`) restrito a ações primárias, FAB de captura rápida e indicador da aba ativa. Cores de áreas/matérias (`color_hex`) aparecem apenas em marcadores discretos, sempre acompanhadas do nome da área.
- **Ergonomia e tipografia**: gestos de deslizar com opção de desfazer via `SnackBar`, resposta háptica leve ao concluir itens ou ciclos, estados vazios curtos com ação direta e `FontFeature.tabularFigures()` em contadores, notas e médias.

## Estrutura do repositório

```text
lib/
├── core/
│   ├── router/
│   │   └── app_router.dart     # Rotas e shell de navegação (Hoje, Acadêmico, Foco, Mais)
│   └── theme/
│       ├── app_theme.dart      # ColorScheme dark/light e tema Material 3
│       └── tokens.dart         # Paleta, espaçamentos, raios e durações
├── features/                   # Módulos por funcionalidade
└── main.dart                   # Ponto de entrada com ProviderScope e MaterialApp.router
design/
└── SKILL.md                    # Regras de design, contraste e acessibilidade do app
test/
└── widget_test.dart            # Testes de navegação entre abas e escalonamento de texto
```

## Como executar

Pré-requisitos: Flutter SDK compatível com Dart `^3.14.3` e ambiente Android configurado (`applicationId: com.strallo.strallo`).

```bash
git clone https://github.com/DeByel/Strallo.git
cd Strallo
flutter pub get
flutter run
```

Para validação estática e execução dos testes:

```bash
flutter analyze
flutter test
```
