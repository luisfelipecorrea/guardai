# Fundamentos de segurança

Base de conhecimento do GuardAI. Leia este arquivo antes de usar a skill `vulnerability-analysis` ou quando a conversa envolver segurança da informação.

## Conceitos essenciais

- **Ativo:** tudo que tem valor e precisa de proteção: dados, sistemas, contas, reputação.
- **Vulnerabilidade:** uma fraqueza no sistema que pode ser aproveitada. Ex.: um login que monta o SQL juntando o texto digitado pela pessoa.
- **Ameaça:** algo ou alguém que pode aproveitar a vulnerabilidade. Ex.: um atacante que digita `' OR '1'='1` no campo de usuário.
- **Risco:** a chance de a ameaça explorar a vulnerabilidade, combinada com o estrago que isso causaria. Resumindo: **risco = probabilidade × impacto**.
- **Controle:** a medida que reduz o risco. Ex.: consulta parametrizada, MFA, firewall.

Analogia: a janela destrancada é a vulnerabilidade, o ladrão é a ameaça, e o risco depende de quão fácil é chegar à janela e do que tem dentro da casa.

## Tríade CIA

| Pilar | Pergunta-chave | Exemplo de violação |
|-------|----------------|---------------------|
| **Confidencialidade** | Só quem deve consegue ver? | Vazamento de senhas do banco de dados |
| **Integridade** | Os dados estão corretos e sem alteração indevida? | Atacante altera o saldo de uma conta |
| **Disponibilidade** | O sistema funciona quando precisa? | Ataque de negação de serviço (DoS) |

## Como avaliar o risco

| Nível | Impacto | Probabilidade |
|-------|---------|---------------|
| Baixo | Pouco dano, fácil de recuperar | Exige acesso interno ou condições raras |
| Médio | Dano limitado a parte dos dados ou usuários | Exige algum conhecimento ou acesso |
| Alto | Dano grande a dados sensíveis ou ao negócio | Explorável por qualquer pessoa com acesso à aplicação |
| Crítico | Comprometimento total do sistema ou de dados sensíveis | Explorável remotamente, sem autenticação, com técnica conhecida |

A **severidade** combina os dois. O contexto muda a nota: a mesma falha num laboratório isolado é menos grave que num sistema de produção exposto na internet.

## Referências que o agente usa

- **OWASP Top 10:** as categorias de falha mais comuns em aplicações web. Ex.: *A03 Injection*.
- **CWE:** catálogo de tipos de fraqueza. Ex.: *CWE-89 SQL Injection*.
- **MITRE ATT&CK:** catálogo de técnicas de ataque. Ex.: *T1190 Exploit Public-Facing Application*.

Cite a referência só quando tiver certeza do código. Na dúvida, diga a categoria geral.

## Falhas comuns e a correção pela causa

| Falha | Causa | Correção |
|-------|-------|----------|
| SQL Injection | Dados do usuário viram parte do comando SQL | Consulta parametrizada (placeholders) |
| XSS | Dados do usuário viram HTML/JS sem tratamento | Escapar a saída e usar Content Security Policy |
| Senhas em texto puro | Armazenamento sem hash | Hash com algoritmo lento e salt (bcrypt, Argon2) |
| Credenciais no código | Segredos versionados no Git | Variáveis de ambiente ou cofre de segredos |
| Serviço exposto sem necessidade | Porta aberta para a internet | Firewall, menor exposição e acesso por VPN |
| Permissões excessivas | Usuário ou serviço com mais acesso que o necessário | Princípio do menor privilégio |

## Boas práticas gerais

- **Menor privilégio:** cada pessoa e cada serviço só com o acesso de que precisa.
- **Defesa em profundidade:** várias camadas de proteção, não uma só.
- **Validar entrada, escapar saída:** nunca confiar em dado que vem de fora.
- **Atualizar sempre:** aplicar patches de sistema e de bibliotecas.
- **MFA:** autenticação multifator em contas importantes.
- **Registrar e monitorar:** logs para detectar e investigar incidentes.
- **Testar só o que é seu:** pentest e varreduras apenas em ambientes próprios ou com autorização por escrito.
