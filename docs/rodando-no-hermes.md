# Rodando o GuardAI no Hermes

Há dois caminhos: direto no WSL (como na aula) ou dentro de um container Docker. Nos dois, o Hermes precisa ser aberto **na pasta do projeto**, a que tem o `AGENTS.md`. Aberto em outro lugar, ele não encontra a skill nem o conhecimento.

## Jeito rápido: scripts prontos

1. **Windows:** baixe [`scripts/instalar-wsl.ps1`](../scripts/instalar-wsl.ps1) e rode no PowerShell como administrador:

   ```powershell
   Set-ExecutionPolicy -Scope Process Bypass -Force; .\instalar-wsl.ps1
   ```

2. **Ubuntu (WSL):** abra o Ubuntu e rode:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/luisfelipecorrea/guardai/main/scripts/setup-guardai.sh | bash
   ```

   Ele instala as dependências e o Hermes, baixa o projeto em `~/guardai` e roda o teste do laboratório. Depois é só `hermes setup` e `cd ~/guardai && hermes`.

## Opção A: WSL (Windows), passo a passo

1. Instale o WSL com Ubuntu, num PowerShell como administrador, e reinicie quando pedir:

   ```powershell
   wsl --install -d Ubuntu
   ```

2. No terminal do Ubuntu, instale o Hermes pelo instalador oficial ([documentação](https://hermes-agent.nousresearch.com/docs)):

   ```bash
   curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
   ```

3. Configure o modelo. O jeito mais simples é o assistente, que faz o login (Nous Portal, OpenRouter, OpenAI ou outro provedor):

   ```bash
   hermes setup
   ```

   Para usar uma chave, por exemplo da OpenRouter: `hermes config set OPENROUTER_API_KEY sua_chave`. As chaves ficam em `~/.hermes/.env`, fora deste repositório.

4. Clone o projeto e abra o Hermes dentro dele:

   ```bash
   git clone https://github.com/luisfelipecorrea/guardai.git
   cd guardai
   hermes
   ```

## Opção B: container Docker

Com Docker Desktop (Windows, usando o WSL 2) ou Docker no Linux, na pasta do projeto:

```bash
docker compose build
docker compose run --rm guardai hermes setup   # só na primeira vez
docker compose run --rm guardai                 # abre o Hermes na pasta do projeto
```

O projeto é montado em `/workspace` e a configuração do Hermes fica num volume (`hermes-home`), então as chaves não vão para o Git.

## Roteiro de teste (o mesmo da aula)

1. **Análise do código vulnerável.** No Hermes, peça:

   ```
   Você é um especialista em AppSec. Analise o arquivo lab/app.py: encontre a falha,
   explique como ela seria explorada, cite a técnica do MITRE ATT&CK e me oriente a corrigir.
   ```

2. **Validação.** Rode `python3 lab/test_login.py` e peça ao agente uma nova varredura em `lab/app_seguro.py` para confirmar que o SQL Injection foi mitigado.

3. **Perguntas de contexto.** Descreva um cenário e confira se ele pergunta antes de sugerir comandos:

   ```
   Tenho um servidor Ubuntu de laboratório exposto na internet. O que eu faço para deixá-lo seguro?
   ```

4. **Formato padrão.** Peça o relatório final e confira se ele segue `skills/vulnerability-analysis/report-template.md`.

Tire os prints de cada etapa e salve em `docs/prints/`.
