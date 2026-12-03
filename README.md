# 🛡️ GuardAI: DIO Agent especialista em cibersegurança

> Desafio de Projeto do **Bootcamp AWS Cibersegurança** da [DIO](https://dio.me), feito sobre o repositório base [digitalinnovationone/dio-agent](https://github.com/digitalinnovationone/dio-agent).

## A especialização, e por quê

Transformei o DIO Agent no **GuardAI**, um mentor de segurança de aplicações (AppSec). Um chat genérico, quando recebe um código vulnerável, costuma devolver o patch direto. O GuardAI faz o que um profissional de segurança faria: **pergunta o contexto**, identifica a falha com referências reais (OWASP Top 10, CWE, MITRE ATT&CK), avalia **impacto, probabilidade e severidade**, orienta a correção pela causa e **valida** o resultado.

Nenhum modelo foi treinado: a especialização é feita só com arquivos em Markdown que o harness lê.

## Arquivos criados ou alterados

| Tipo | Arquivo | O que faz |
|------|---------|-----------|
| Skill (nova) | [`skills/vulnerability-analysis/SKILL.md`](skills/vulnerability-analysis/SKILL.md) | Roteiro da análise em 7 etapas, com regras defensivas |
| Skill (nova) | [`skills/vulnerability-analysis/README.md`](skills/vulnerability-analysis/README.md) | Explicação da skill para pessoas |
| Skill (nova) | [`skills/vulnerability-analysis/report-template.md`](skills/vulnerability-analysis/report-template.md) | Formato padrão do relatório (melhoria escolhida) |
| Conhecimento (novo) | [`agent/knowledge/security-basics.md`](agent/knowledge/security-basics.md) | Vulnerabilidade, ameaça, risco, tríade CIA, avaliação de risco e boas práticas |
| Persona (alterado) | [`agent/persona.md`](agent/persona.md) | Seção "Modo GuardAI": postura de especialista em AppSec, ética e "perguntar antes de agir" |
| Agente (alterado) | [`AGENTS.md`](AGENTS.md) | Nova linha na tabela de skills e o novo arquivo na base de conhecimento |
| Laboratório (novo) | [`lab/app.py`](lab/app.py) | Login propositalmente vulnerável a SQL Injection |
| Laboratório (novo) | [`lab/app_seguro.py`](lab/app_seguro.py) | O mesmo login corrigido com consulta parametrizada |
| Laboratório (novo) | [`lab/test_login.py`](lab/test_login.py) | Teste que confirma a falha no `app.py` e a mitigação no `app_seguro.py` |
| Ambiente (novo) | [`docker/Dockerfile`](docker/Dockerfile) e [`docker-compose.yml`](docker-compose.yml) | Container com o Hermes para rodar o agente isolado |
| Documentação (nova) | [`docs/rodando-no-hermes.md`](docs/rodando-no-hermes.md) | Como rodar no Hermes (WSL ou Docker) e o roteiro de teste |
| Evidências | [`docs/prints/`](docs/prints/README.md) | Prints das análises conduzidas pelo agente |

## Melhoria escolhida: análise sempre no mesmo formato

Das ideias de evolução do desafio, escolhi fazer a análise **sair sempre no mesmo formato**. Toda análise termina no [`report-template.md`](skills/vulnerability-analysis/report-template.md), com alvo, ambiente, referências, pilar CIA, impacto, probabilidade, severidade, correção, validação e status. Assim dá para comparar casos diferentes lado a lado, como num registro de vulnerabilidades de verdade.

## Como rodar

Resumo (detalhes em [`docs/rodando-no-hermes.md`](docs/rodando-no-hermes.md)):

```bash
# 1. Instale o Hermes (Linux ou WSL)
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
hermes setup

# 2. Abra o Hermes NA PASTA do projeto
cd guardai-dio-agent
hermes
```

Ou em container: `docker compose build` e depois `docker compose run --rm guardai`.

Para validar a correção do laboratório sem IA nenhuma:

```bash
python3 lab/test_login.py
```

```
[OK] app.py: login legítimo funciona
[OK] app.py: senha errada é recusada
[OK] app.py: SQL Injection ENTRA sem senha (falha confirmada)
[OK] app_seguro.py: login legítimo funciona
[OK] app_seguro.py: senha errada é recusada
[OK] app_seguro.py: SQL Injection é bloqueado (mitigado)
```

## Cuidados éticos

Todos os testes usam só o código de laboratório deste repositório. A skill recusa alvos de terceiros, explica a exploração sem entregar ferramentas de ataque e não sugere comandos que alteram o sistema antes de entender o contexto.

---

# 🤖 DIO Agent

> Seu mentor com Inteligência Artificial para aprender mais e melhor na [DIO](https://dio.me).

O **DIO Agent** é um agente de IA que acompanha você na sua jornada de estudos. Ele conhece as experiências da DIO (Bootcamps, Formações, Cursos, Desafios e muito mais) e ajuda você a estudar, praticar e planejar a sua carreira.

Você não precisa saber programar nem instalar nada complicado. Em **3 passos**, o seu mentor está pronto para usar.

---

## ✨ Três palavras para começar

- 🧠 **Agente de IA:** um chatbot responde perguntas. Um *agente* vai além: lê, planeja e executa passos para ajudar você a alcançar um objetivo. É a diferença entre alguém que explica o caminho e alguém que caminha junto com você.
- 🖥️ **Harness:** é o programa onde o agente roda. O agente é o mentor, e o harness é a sala onde vocês se encontram. O mesmo mentor atende em salas diferentes, por isso o DIO Agent funciona em vários harnesses.
- 🧩 **Skill:** é uma habilidade do agente, descrita em um guia passo a passo. Você não precisa chamar a skill: o agente percebe o que você precisa e usa a certa sozinho.

Esses e outros termos estão no [Glossário](docs/glossary.md).

---

## 🚀 Comece em 3 passos

### 1️⃣ Instale um harness

Recomendamos o **Google Antigravity**, que tem limites de uso generosos para quem está começando. Mas qualquer harness da lista funciona: escolha um e siga a instalação da documentação oficial dele.

| Harness | Documentação oficial |
|---------|----------------------|
| Google Antigravity (recomendado) | https://antigravity.google/docs |
| Claude Code | https://code.claude.com/docs |
| Codex | https://developers.openai.com/codex |
| OpenCode | https://opencode.ai/docs |
| Hermes | https://hermes-agent.nousresearch.com/docs |

### 2️⃣ Baixe o DIO Agent e abra no harness

Baixe este repositório do jeito mais simples para você:

- **Com Git:** no terminal, rode `git clone https://github.com/digitalinnovationone/dio-agent.git`
- **Sem Git:** no topo desta página, clique no botão verde **Code**, depois em **Download ZIP**, e extraia a pasta.

Depois, abra no harness a pasta do projeto, a que tem o arquivo `AGENTS.md` (pelo Git, ela se chama `dio-agent`; pelo .zip, `dio-agent-main`). O harness lê esse arquivo sozinho, e o agente já sabe quem é: o seu mentor de estudos da DIO.

### 3️⃣ Converse

Fale naturalmente, com as suas palavras. Nas primeiras vezes, vale usar um dos [modelos de prompt](#-modelos-de-prompt) abaixo: quanto mais contexto você dá, melhor o agente ajuda.

---

## 🧩 As skills do agente

| Skill | Para que serve | Experimente pedir |
|-------|----------------|-------------------|
| [Plano de estudos](skills/study-plan/SKILL.md) | Organiza o que estudar, em que ordem e em quanto tempo | "Quero concluir este Bootcamp em 2 meses, me ajuda?" |
| [Destravar desafio](skills/unblock-challenge/SKILL.md) | Conduz você até a solução de um desafio, sem dar a resposta pronta | "Travei nesse desafio, me ajuda?" |
| [Explicar conceito](skills/explain-concept/SKILL.md) | Explica conceitos de forma simples, com analogias e exemplos | "Não entendi o que é uma API." |
| [Pesquisa na web](skills/web-search/SKILL.md) | Responde dúvidas atuais (versões, lançamentos, mercado) com fontes citadas | "Qual a versão estável do Node hoje?" |
| [Revisão de portfólio](skills/portfolio-review/SKILL.md) | Dá feedback sobre o seu portfólio e GitHub antes de buscar vagas | "O que falta no meu GitHub para uma vaga júnior?" |
| [Caminho AI Builder](skills/ai-builder-path/SKILL.md) | Ajuda você a escolher o próximo passo na Carreira AI Builder | "Qual Formação AI Builder combina comigo?" |
| [Análise de vulnerabilidades (GuardAI)](skills/vulnerability-analysis/SKILL.md) | Analisa código ou servidor como um profissional de AppSec: contexto, risco e correção | "Esse login em Python tem alguma falha?" |

A pesquisa na web usa a busca do seu harness. Se ele não tiver busca própria, veja [como conectar o You.com](docs/youcom-mcp.md), que tem uma opção gratuita.

---

## 📝 Modelos de prompt

Copie, preencha o que está entre colchetes e envie. Não precisa de formato perfeito: o agente pede mais detalhes se precisar.

**🗺️ Plano de estudos**

```
Quero montar um plano de estudos.
- Meu objetivo: [ex: ser dev back-end, concluir um Bootcamp]
- O que quero fazer na DIO: [link ou nome do Bootcamp, Formação, Aceleração ou Carreira]
- O que já tenho: [um plano de ação ou de estudos, se tiver]
- Meu nível hoje: [iniciante, intermediário, avançado]
- Tempo disponível: [ex: 1 hora por dia, de segunda a sexta]
```

**🔓 Destravar desafio**

```
Estou travado em um Desafio de [Código, Projeto ou Criativo] da DIO.
- O que o desafio pede: [cole o enunciado ou, no Desafio de Projeto, o link do repositório do desafio]
- Onde eu travei: [explique o ponto da dificuldade]
- Meu código ou repositório: [cole o código ou o link, se tiver]
Me ajuda a destravar sem dar a resposta pronta.
```

**💡 Explicar conceito**

```
Me explica o conceito de [ex: API, laço de repetição, herança].
- Meu nível: [nunca vi, já ouvi falar, quero aprofundar]
```

**🧭 Caminho AI Builder**

```
Quero escolher meu próximo passo na Carreira AI Builder.
- O que quero construir com IA: [ex: um produto para o meu negócio, um software, agentes que automatizam processos, ainda não sei]
- Minha experiência com programação: [nenhuma, o básico, trabalho com desenvolvimento]
- Meu objetivo: [ex: mudar de carreira, tirar uma ideia do papel]
```

---

## 🔄 Mantenha o DIO Agent atualizado

O DIO Agent evolui com o tempo. Se você usou Git, rode `git pull` no terminal, dentro da pasta (ou peça para o próprio agente rodar). Se baixou o .zip, baixe de novo.

---

## 🗂️ Estrutura do repositório

```
dio-agent/
├── README.md                Este guia
├── AGENTS.md                Definição do agente (lida pelo harness)
├── CLAUDE.md                Atalho para o Claude Code
├── agent/
│   ├── persona.md           A personalidade e o tom do agente
│   └── knowledge/           O que o agente sabe sobre a DIO e sobre segurança
├── skills/                  Uma pasta por skill, cada uma com o seu SKILL.md
│   └── vulnerability-analysis/   Skill do GuardAI
├── lab/                     Código de laboratório (vulnerável e corrigido) e teste
├── docker/                  Dockerfile do Hermes
├── docker-compose.yml       Sobe o Hermes em container
└── docs/
    ├── glossary.md          Glossário de termos
    ├── youcom-mcp.md        Como conectar a busca do You.com
    ├── rodando-no-hermes.md Como rodar o GuardAI e o roteiro de teste
    └── prints/              Evidências das análises
```

---

## 🤝 Contribua

Tem uma ideia de skill? Veja [como criar uma skill](skills/README.md) e abra um pull request.

---

## 💬 Sobre este projeto

O DIO Agent foi criado para acompanhar você nos Bootcamps e Formações da DIO. A ideia é simples: aprender na era da IA fica mais fácil quando você tem um mentor disponível a qualquer hora.

Bons estudos, e vem com a gente. 🚀
