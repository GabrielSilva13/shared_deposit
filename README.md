# 📊 Shared Deposit Boards

App mobile **offline-first** (Flutter) para **metas financeiras compartilhadas** — com **gamificação saudável** e **planejamento inteligente** voltado à realidade brasileira.

> Para casais/duplas que querem organizar depósitos de forma visual, realista e transparente, sem punições do tipo “streak diário”.

---

## ✨ Visão Geral

O **Shared Deposit Boards** permite que duas pessoas compartilhem **boards de depósitos** baseados em **sequências aritméticas** (ex.: termos 1…250).

Cada board representa um objetivo (viagem, reserva, compra etc.) e possui um grid de termos **únicos**:  
cada número pode ser marcado **apenas uma vez**, por apenas uma pessoa — garantindo integridade e histórico auditável.

Além de registrar depósitos, o app **planeja e recomenda** ações com base em:
- salários (um ou mais por participante)
- orçamento mensal realista (percentual ou valor fixo)
- ritmo histórico de depósitos
- risco de deixar valores altos para o final

---

## ✅ Funcionalidades

- Boards compartilhados (2 participantes)
- Grid de termos únicos (um termo só pode ser usado uma vez)
- Offline-first: funciona 100% sem internet
- Sincronização opcional (backup e multi-dispositivo)
- Histórico/auditoria (“quem fez o quê”)
- Planejamento por salário (previsão de término + orçamento)
- Recomendações inteligentes para evitar gargalo no final
- Gamificação saudável (sem streak diário)

---

## 🧩 Conceitos

### Boards
- Objetivo financeiro compartilhado
- Criar / editar / arquivar (soft delete)

### Termos (Depósitos)
- Baseados em sequência aritmética
- Cada termo é único (ex.: “37” só pode ser usado uma vez)
- Valores armazenados em **centavos (int)** para evitar erro de ponto flutuante

### Participantes
- Dois usuários por board (ex.: Você / Parceiro(a))
- Contribuições visíveis e auditáveis

---

## 🧮 Modelo Matemático

Soma total prevista (sequência aritmética):
```

S = n / 2 * (2a1 + (n - 1) * d)

````

---

## 🧠 Planejamento por Salário (Diferencial)

Cada board pode ter um ou mais salários associados por participante:
- salário mensal
- percentual comprometido (ex.: 10%)
- ou valor fixo mensal

O app calcula:
- orçamento mensal total
- quantos termos cabem no mês
- previsão de término
- risco de concentrar valores altos no final

Exemplo de insight:
> “Se os 8 maiores termos ficarem para o final, o último mês pode ultrapassar R$ 1.100.  
> Sugestão: consumir alguns termos altos agora.”

---

## 🔐 Regras de Integridade

### Unicidade (um termo por vez)
Garantida no backend:
```sql
UNIQUE(board_id, term_index)
````

### Reversão (desmarcar)

* Até 24h: quem marcou pode reverter
* Após 24h: apenas admin do board
* Exige confirmação + motivo + registro no histórico (soft delete)

### Undo rápido

Snackbar “Desfazer” por alguns segundos após marcar, evitando reversões formais.

---

## 🤝 Compartilhamento e Autenticação (Supabase)

* Dois usuários no Supabase Auth
* Login com seleção de perfil (ex.: “Eu / Parceiro(a)”)
* Modelo atual pode usar a mesma senha por praticidade (e evolui depois)

---

## 🏗️ Estrutura do Projeto

```
lib/
  application/
    controllers/
    services/

  core/
    config/
      auth_config.dart

  data/
    local/
      db/
    repositories/

  presentation/
    pages/
    shared/

  main.dart
```

---

## 🗄️ Persistência

* Local: SQLite (Drift) como base offline-first
* Remoto: Supabase (Auth/DB/RPC) para sync opcional e backup

---

## 🧰 Stack

* Flutter + Dart
* SQLite (Drift)
* Supabase (Auth/DB/RPC)
* Docker/CI (quando aplicável)

---

## ▶️ Como rodar localmente

### Pré-requisitos

* Flutter instalado
* Um projeto no Supabase (URL + anon key)

### 1) Instalar dependências

```bash
flutter pub get
```

### 2) Criar arquivo `.env` (na raiz do projeto)

Crie um `.env` baseado no `.env.example`:

```bash
cp .env.example .env
```

Preencha os valores.

### 3) Rodar

```bash
flutter run
```

---

## 🔑 Configuração de Ambiente

Este repositório usa `.env` local (não versionado) para configurar Supabase e afins.

> Importante: como é um app cliente, **nenhum segredo fica realmente secreto** no build.
> Use apenas chaves públicas (ex.: `anon`) e aplique regras de segurança no backend.

Arquivos:

* `.env` (local, ignorado pelo git)
* `.env.example` (versionado, sem segredos)

---

## 🖼️ Screenshots (opcional)

Pasta sugerida:

```
assets/screenshots/
  boards.png
  board_detail.png
  planning.png
```

Depois, é só descomentar esta seção e inserir as imagens:

<!--
## 🖼️ Screenshots

| Boards | Detalhe | Planejamento |
|---|---|---|
| ![](assets/screenshots/boards.png) | ![](assets/screenshots/board_detail.png) | ![](assets/screenshots/planning.png) |
-->

---

## 📦 Status

🟢 MVP em desenvolvimento

---

## 📄 Licença

A definir (MIT / Apache-2.0 / Proprietária)

