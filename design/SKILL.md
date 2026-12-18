---
name: strallo-design
description: Regras de design do Strallo (Flutter, Android, Material 3, flat e minimalista). Use antes de criar ou alterar qualquer widget, tela ou tema do app.
---

# Strallo — regras de design

Este arquivo manda. Em conflito com qualquer outra referência de design (inclusive `.design-rules/`, que é Apple HIG), vale o que está aqui e o Material 3.

## 1. Ordem de prioridade

1. Acessibilidade
2. Clareza e hierarquia
3. Consistência com Material 3 / Android
4. Identidade do Strallo
5. Polimento visual

Se uma decisão melhora o 5 e piora o 1, não faça.

## 2. Tokens (um único lugar)

- Todos os valores visuais vivem em `lib/core/theme/` (`tokens.dart` e `app_theme.dart`). Widgets não têm número mágico de cor, espaçamento, raio ou borda.
- Espaçamento: escala de 4 (`4, 8, 12, 16, 24, 32`).
- Raio: `8` (chips, campos), `12` (cards), `16` (bottom sheets). Não inventar outros.
- Borda: `1px` com `colorScheme.outlineVariant`. Sem sombra (`elevation: 0`).
- Cor: a paleta da seção 2.1 é a única fonte. Nada de `Color(0x...)` em tela, exceto o swatch de `subjects.color_hex` (tags de matéria/área).
- Superfícies: `surfaceContainerLow` / `surfaceContainer` em vez de cor fixa.

## 2.1 Paleta (definida pelo Byel)

Dark mode é o padrão e a paleta nasceu nele. Não troque matiz nem invente cores novas fora desta seção.

| Token | Hex | Papel no `ColorScheme` (dark) |
| --- | --- | --- |
| `bg` | `#171717` | `surface` (fundo do app) |
| `surface` | `#202020` | `surfaceContainerLow` (cards, barra de navegação) |
| `surfaceLight` | `#292929` | `surfaceContainer` (sheets, campos, chips) |
| `ink` | `#f7f4ef` | `onSurface` |
| `muted` | `#a7a29b` | `onSurfaceVariant` (texto secundário) |
| `mutedDark` | `#77736f` | só `outline` e estado desabilitado, nunca texto |
| `line` | branco a 10% | `outlineVariant` |
| `orange` | `#ff8600` | `primary` e `primaryContainer` |
| `orangeLight` | `#ffb15b` | realce de foco/pressionado do primário |
| `purple` `#9b7cff`, `blue` `#6ca7ff`, `green` `#7bcf9d` | | só tags de matéria/área |

Regras:

- Monte um `ColorScheme` explícito com esses valores (`ColorScheme(...)` ou `fromSeed(...).copyWith(...)`). `fromSeed` sozinho gera tons próprios e foge da paleta.
- Laranja é raro: FAB, botão primário, indicador da aba ativa e foco. Nunca como fundo de seção nem decoração.
- Texto sobre laranja é `#171717` (7.39:1). Nunca `ink` sobre laranja (2.21:1).
- `mutedDark` dá 3.81:1 no fundo e 3.09:1 em `surfaceLight`: não serve pra texto.
- Tag de matéria: a cor aparece só como ponto ou faixa. O nome fica em `onSurface`.
- Erro: a paleta não tem vermelho. Ajuste meu: `error` = `#ff6b6b` (6.46:1 no fundo, 5.24:1 em `surfaceLight`). O Byel pode trocar.

Contrastes calculados (WCAG) no dark, fundo / `surfaceLight`: `ink` 16.34 / 13.26, `muted` 7.07 / 5.74, `orange` 7.39 / 6.00, `purple` 5.74 / 4.66, `blue` 7.35 / 5.96, `green` 9.61 / 7.80.

### Light mode (derivado da paleta, ajuste meu, o Byel confirma)

A paleta é dark-native: `#ff8600` sobre branco dá 2.42:1 e não serve como texto. No light:

- Fundo `#f7f4ef` (o `ink` do dark), cards `#ffffff`, containers `#efebe4`, texto `#171717`, `muted` `#5f5a54` (6.22:1), linha preto a 10%.
- `primary` `#a84f00` (5.06:1 no fundo, texto branco sobre ele 5.55:1). `primaryContainer` `#ff8600` com `#171717` por cima: o FAB do M3 usa `primaryContainer`, então mantém o laranja da marca.
- Tags no light: purple `#5f43d0`, blue `#2563c4`, green `#247a4d`. O banco guarda o hex base (dark) e o swatch escolhe a variante pelo `Brightness`.
- `error` `#c93a3a` só sobre fundo e cards (4.61 / 5.06). Em `#efebe4` dá 4.26: não use texto de erro ali.

## 3. Componentes (Material 3 primeiro)

- Use o widget nativo do Material 3 antes de criar um customizado.
- Navegação: `NavigationBar` com no máximo 4 destinos (Hoje, Acadêmico, Foco, Mais).
- Ação principal: um único `FloatingActionButton` na aba Hoje (captura rápida).
- Captura rápida: `showModalBottomSheet` com `isScrollControlled: true`, campo de título já focado e `viewInsets` do teclado respeitado.
- Card: `Card.outlined` (ou `Card` com `elevation: 0` e borda de 1px). Sem sombra.
- Concluir/desfazer: `Dismissible` + `SnackBar` com ação "Desfazer". Swipe à direita conclui. Swipe à esquerda faz **uma** ação só (a definida no prompt da tarefa; se não definida, pergunte).
- Ícones: Material Icons (variante `outlined` ou `rounded`, uma só no app inteiro). Nada de ícone dentro de círculo colorido por decoração.
- Háptico: `HapticFeedback.lightImpact()` ao concluir tarefa/hábito e ao fim de um ciclo de foco.

## 4. Contra o visual genérico de app feito por IA

O Strallo é quieto e utilitário. A identidade vem de poucos elementos bem feitos, não de enfeite.

- **Um elemento de assinatura, o resto discreto.** Candidatos (escolha do Byel): faixa lateral de 3dp com a cor da matéria nos cards de tarefa; números tabulares grandes no timer e nas médias. Se nenhum estiver decidido, não invente: use só o tema.
- Hierarquia por tamanho, peso e espaçamento do texto, não por caixas dentro de caixas.
- Proibido: gradientes, glassmorphism/blur, sombras pesadas, ilustrações em empty state, emoji como ícone, saudação do tipo "Bom dia, Fulano!", numeração 01/02/03 em conteúdo que não é sequência, listas de cards idênticos com ícone + título + subtítulo sem diferença de importância.
- Antes de entregar uma tela, pergunte: "dá pra remover algum elemento sem perder informação?". Se dá, remova.

## 5. Tipografia

- Só os papéis de `Theme.of(context).textTheme` (`titleMedium`, `bodyMedium`, etc.). Sem `fontSize` solto.
- `FontFeature.tabularFigures()` no timer, notas, médias e contagens.
- Fonte padrão: Roboto do sistema. Se usar Inter, empacote como asset (app offline-first: o `google_fonts` baixa a fonte em runtime por padrão).

## 6. Acessibilidade (verificável)

- Alvo de toque mínimo 48x48dp.
- Contraste de texto: 4.5:1 (3:1 para texto grande). Calcule com os valores reais quando criar cores novas.
- `IconButton` sempre com `tooltip`; ícone sem texto precisa de `Semantics`/`semanticLabel`.
- Nunca comunicar só por cor: a matéria aparece com cor **e** nome.
- Testar com `textScaler` em 1.5 e 2.0 sem overflow.
- Respeitar `MediaQuery.disableAnimations`. Animação curta e rara em ações frequentes.
- Conteúdo dentro de `SafeArea`.

## 7. Estados

Toda lista e tela com dados trata os três estados: carregando, erro e vazio. Com Riverpod, use `AsyncValue.when` e não deixe nenhum dos três de fora.

- Vazio: uma frase curta + um botão de ação.
- Erro: diz o que aconteceu e o que fazer. Sem "Ops!".

## 8. Texto da interface (pt-BR)

- Capitalização de frase (padrão do Material): "Nova tarefa", não "Nova Tarefa".
- Botões com verbo específico: "Salvar tarefa", "Adicionar matéria". Evitar "Enviar" e "OK" genéricos.
- Datas e horas sempre com `intl` em `pt_BR`, nunca montadas à mão.
- Sem jargão, sem texto de marketing.

## 9. O que consultar em `.design-rules/` (opcional)

Só sob demanda, quando houver uma decisão nova de acessibilidade, tipografia ou cor, e só nestas páginas: `.design-rules/references/hig/accessibility.md`, `typography.md`, `color.md`. Não leia o `SKILL.md` de lá nem carregue as outras páginas: o que importava dele (anti-template, tokens, acessibilidade) já está nas seções 2, 4 e 6 deste arquivo. **Não aplicar** convenções específicas da Apple: tab bar/sheets/toolbars do iOS, SF Symbols, Liquid Glass, Dynamic Island, Apple Pay, medidas em pt. Na dúvida entre HIG e Material 3, Material 3.

## 10. Checklist de entrega

Ao terminar uma tela ou componente, responda em até 5 linhas:

1. Quais regras deste arquivo foram aplicadas (por número da seção).
2. Tokens usados ou criados (e em qual arquivo).
3. Estados cobertos (carregando, erro, vazio).
4. Acessibilidade conferida (48dp, contraste, `textScaler`).
5. `flutter analyze` sem erros? Qualquer regra que você não conseguiu cumprir, diga qual e por quê.
