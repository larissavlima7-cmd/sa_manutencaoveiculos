# Documentação de Requisitos de Software (DRS/ SDR) - App Manutenção de Veiculos

**Padrão de Referência:** ISO/IEC/IEEE:2018

**Versão:** 1.0

---
## 1. Introdução

### 1.1 Finalidade
Este documento tem como objetivo detalhar os requisitos e a estrutura do app de Manutenção de Veiculos, que utiliza Flutter para a internace e o banco SQLite para a persistência de dados.

### 1.2 Escopo do Sistema
O aplicativo tem como publico-alvo proprietários, gestores e funcionários de oficinas mecânicas. Ele facilita o controle de veiculos e manutenções, permitindo o cadastro e a visualização de cada um. 

* **O que está no escopo:** Cadastro offline, persistência em banco relacional local (SQLite), validação de formulários.
* **O que está fora de escopo:** Autenticação de usuários (login), sincronização em nuvem (Cloud API), notificações *push* em tempo real e gateway de pagamento.

---

## 2. Descrição Geral

### 2.1 Perspectiva do Produto
A aplicação, organizada e profissional, funciona de forma independente e no modo offline.

### 2.2 Funções do Produto

* Cadastrar Veículos
* Visualizar a lista de Veículos na página principal
* Acesso ao cadastro e lista de manutenções por meio da página de listagem de veículos

### 2.3 Classes e Características dos Usuários

* **Proprietário/Funcionário da Oficina Mecânica:** Exige apenas nível básico de tecnologia, com operações simples e sem barreiras. O aplicativo foi projetado de forma funcional e intuitiva para se adaptar à rotina prática do usuário.

---
## 3. Requisitos do Sistema

### 3.1 Requisitos Funcionais (RF)
| Identificador | Requisito | Descrição | Prioridade |
| --- | --- | --- | --- |
| **RF-001** | Cadastrar Veículo| O sistema deve permitir a inserção de um novo veículo contendo: marca, modelo, ano, placa e quilometragem inicial. | Essencial |
| **RF-002** | Listar Veiculos| A tela inicial do sistema deve exibir uma listagem de todos os veículos armazenados em ordem alfabética. | Essencial |
| **RF-003** | Visualizar Detalhes | O sistema deve exibir mais detalhes do Veículo selecionado, como as manutenções já realizadas.| Essencial |
| **RF-004** | Cadastrar Manutenção| O sistema deve permitir o agendamento de uma manutenção vinculada a um veículo, informando: tipo de serviço, quilometragem do momento, custo, data e observações. | Essencial |
| **RF-005** | Persistência Local | O sistema deve salvar todas as alterações de forma permanente no banco de dados SQLite interno do aparelho. | Essencial |

### 3.2 Requisitos Não-Funcionais (RNF)
| Identificador | Requisito | Descrição | Categoria |
| --- | --- | --- | --- |
| **RNF-001** | Portabilidade | O aplicativo deve rodar em sistemas operacionais Android (versão 9.0 ou superior). | Portabilidade |
| **RNF-002** | Desempenho | O tempo de carregamento da lista de veiculos e manutenções não deve exceder 2 segundos. | Eficiência |
| **RNF-003** | Disponibilidade | O aplicativo deve funcionar 100% do tempo em modo offline, sem exigir conexão com a internet. | Confiabilidade |
| **RNF-004** | Arquitetura | O código-fonte deve respeitar a separação em camadas (`lib/models`, `lib/controllers`, `lib/database`, `lib/screens`). | Manutenibilidade |

---

## 4. Diagramas de Engenharia de Software

### 4.1 Diagrama de Casos de Uso

Mostra o comportamento do sistema na perspectiva do usuário

```mermaid

graph LR

    Usuario[Funcionário da Oficina Mecânica]
    Usuario --> UC1[RF-001: Cadastrar Veiculo]
    Usuario --> UC2[RF-002: Listar Veículos]
    Usuario --> UC3[RF-003: Visualizar Detalhes do Veículo]
    Usuario --> UC4[RF-004: Agendar uma Manutenção]

    UC3 --> |Include| UC5[Visualizar Histórico de Manutenções]

```

### 4.2 Diagrama de Classes

Demonstra as Entidades do Sistema, seus atributos métodos e o relacionamento entre as classes
<!-- "+" Representa que é publico-->

```mermaid
classDiagram
    class Veiculo{
        +int id
        +String marca
        +String modelo
        +int ano
        +String placa
        +int kmInicial
        +toMAp() Map
        +fromMap(Map) Veiculo
    }


    class Manutencao{
        +int id
        +int veiculoId
        +String tipoServico
        +String data
        +int kmManutencao
        +double custo
        +String obs
        +toMap() Map
        +fromMap(Map) Manutencao
    }

    Veiculo "1" --> "0..*" Manutencao : possui 
```

### 4.3 Diagrama de Fluxo (Cadastro de Veículo)
Ilustra o fluxo que o usuário percorre, para realizar um cadastro de veículo no software

```mermaid

graph TD
    A([Início: Tela de Listagem dos Veículos]) --> B[Clicar em 'Novo Veiculo]
    B --> C[Abrir Tela add_veiculo]
    C --> D[Preencher: marca, modelo, ano, placa, kmInicial]
    D --> E{Campos Obrigatórios Preenchidos?}
    E -- Não --> F[Exibir Alertas]
    F --> D
    E -- Sim --> G[Acionar VeiculoController.inserirVeiculo()]
    G --> H[Chamar DatabaseHelper.inserirVeiculo]
    H --> I[Gravar registro na tabela 'veiculos' do SQLite]
    I --> J[Exibir Mensagem de Sucesso]
    J --> K[Retornar para a Tela de Listagem de Veiculos Atualizada]
    K --> L([Fim])
    
```
### 4.4 Diagrama de Fluxo (Agendamento de Manutenção)
Ilustra o fluxo que o usuário percorre, para realizar o cadastro de uma manutenção no software

```mermaid

graph TD
    A([Início: Tela de Listagem dos Veículos]) --> B[Clicar em item da lista de Veiculos]
    B --> C[Abrir Tela list_manutencao]
    C --> D[Clicar no botão de adicionar no canto inferior direito]
    D --> E[Abrir add_Manutencao]
    E --> F[Preencher: tipoServico, data, kmManutencao, custo, obs]
    F --> G{Campos Obrigatórios Preenchidos?}
    G -- Não --> H[Exibir Alertas]
    H --> F
    G-- Sim --> I[Acionar ManutencaoController.salvarManutencao()]
    I --> J[Chamar DatabaseHelper.inserirManutencao]
    J --> K[Gravar registro na tabela 'manutencao' do SQLite]
    K --> L[Exibir Mensagem de Sucesso]
    L --> M[Retornar para a Tela da listagem de manutenções]
    M --> N([Fim])
    
```
---

## 5. Análise de Risco

| Identificador | Risco | Descrição | Categoria |
| --- | --- | --- | --- |
| **R-001** | Incompatibilidade de Versão| O aplicativo pode apresentar falhas ou travamentos de execução caso seja rodado em APIs antigas do Android.| Técnico |
| **R-002** | Bloqueio de Caracteres | O Windows pode bloquear a compilação do APK devido a caracteres especiais ou acentos (como ç ou ã) no caminho das pastas. | Ambeinte |
| **R-003** | Corrupção de Dados | O encerramento abrupto do aplicativo ou falta de bateria durante um salvamento pode corromper o banco local SQLite. | Confiabilidade |
| **R-004** | Degradação de Desempenho |O crescimento indefinido do histórico de manutenções de um veículo pode causar lentidão no carregamento da tela.| Eficiência |

## 6. Controle de Versões
| Versão | Data | Descrição | Autor |
| --- | --- | --- | --- |
| Versão 1| 22/06/2026 | Concepção Inicial, Mapeamento de Requisitos e Modelagem de Fluxo Local.| Larissa|