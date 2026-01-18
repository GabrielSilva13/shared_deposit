## 🛡️ Supabase (Configuração mínima recomendada)

> Este app usa Supabase para **Auth** e (opcionalmente) **sync/backup**.  
> Como é um app cliente, a chave `anon` não deve ser tratada como segredo. A segurança real vem de **RLS** + **policies**.

### 1) Criar projeto e obter credenciais
No painel do Supabase:
- pegue `Project URL` → `SUPABASE_URL`
- pegue `anon public key` → `SUPABASE_ANON_KEY`

Coloque no seu `.env` (arquivo local, não versionado).

### 2) Ativar RLS nas tabelas
Ative **Row Level Security (RLS)** em todas as tabelas expostas ao app.

> Dica: se você ainda não tem as tabelas prontas, já deixe RLS como regra desde o começo para evitar “abrir geral” em algum momento.

### 3) Policies (mínimo)
Recomendação mínima (padrão seguro):
- **SELECT**: permitir apenas registros pertencentes a boards onde o usuário é participante
- **INSERT/UPDATE**: permitir apenas se o usuário é participante do board
- **DELETE**: preferir soft delete (auditável) e restringir a administradores quando necessário

> A regra de “termo único” deve existir no backend (constraint/unique), mesmo com validação no app.

### 4) Regras críticas no backend
Mesmo com UI e validações locais, regras de integridade devem ser garantidas no Supabase, por exemplo:
- unicidade de termo por board (`UNIQUE(board_id, term_index)`)
- reversão após 24h apenas para admin (pode ser via RPC ou policy)

---

## 🔒 Segurança e boas práticas

- **Nunca** use `service_role key` no app.
- Use apenas `anon key` + **RLS**.
- Não comite `.env` no repositório.
- Evite logs com dados sensíveis (IDs de usuário, e-mails, etc.) em produção.
```
