# Gerenciador de Tarefas (CRUD) em Dart ✅

Projeto de estudo desenvolvido em **Dart puro** (via terminal) para praticar manipulação de listas de objetos, Orientação a Objetos, Null Safety seguro e as 4 operações básicas de um **CRUD** (*Create, Read, Update, Delete*).

## 🎯 Conceitos Praticados

- **CRUD completo em memória** usando `List<Tarefa>`
- **Programação Orientada a Objetos:** classe, atributos, construtor (`this.`) e método (`concluir`)
- **Separação de responsabilidades** em múltiplos arquivos (`main.dart` e `tarefa.dart`)
- **Null Safety seguro:** uso de `String?`, `int?`, operador `??` e `int.tryParse` (evitando crashes com entradas inválidas)
- **Validação de índices** antes de acessar ou remover itens da lista
- **Entrada e saída no terminal** com `dart:io` (`stdin.readLineSync()`)

## ⚙️ Funcionalidades

Menu interativo via linha de comando com as opções:
- `1` — **Adicionar tarefa** (*Create*): cadastra uma nova tarefa pendente na lista
- `2` — **Listar tarefas** (*Read*): exibe todas as tarefas com seu índice e status (`Concluída: true/false`)
- `3` — **Concluir tarefa** (*Update*): marca a tarefa escolhida como concluída
- `4` — **Deletar tarefa** (*Delete*): remove a tarefa escolhida da lista
- `0` — **Sair**: encerra o programa

## 📁 Estrutura do Projeto

```text
.
├── main.dart    # Menu interativo, controle do loop e gerenciamento da List<Tarefa>
└── tarefa.dart  # Classe Tarefa com descrição, status e método concluir()
```

## 🚀 Como Executar

### Pré-requisitos
- [Dart SDK](https://dart.dev/get-dart) instalado na máquina

### Rodando o projeto
No terminal, dentro da pasta do projeto, execute:

```bash
dart run main.dart
```

## 📌 Melhorias Futuras (Estudos)
- [ ] Extrair a listagem repetida (`for`) para uma função reutilizável `listarTarefas()`
- [ ] Salvar as tarefas em arquivo JSON ou banco SQLite para não perder os dados ao fechar o programa
- [ ] Criar uma interface visual em Flutter consumindo essa lógica
