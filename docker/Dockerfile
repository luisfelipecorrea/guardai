# Container de laboratório para rodar o GuardAI (DIO Agent) no Hermes.
# Build e uso: veja docs/rodando-no-hermes.md
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    PATH="/root/.local/bin:${PATH}"

RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates curl git tar coreutils build-essential libatomic1 python3 \
    && rm -rf /var/lib/apt/lists/*

# Instalador oficial do Hermes (https://hermes-agent.nousresearch.com/docs),
# sem navegador e sem computer-use, que não são necessários aqui.
RUN curl -fsSL https://hermes-agent.nousresearch.com/install.sh -o /tmp/install.sh \
    && bash /tmp/install.sh --skip-browser --skip-computer-use \
    && rm /tmp/install.sh

# O projeto é montado aqui. O Hermes precisa rodar na pasta do projeto
# para encontrar o AGENTS.md, as skills e o conhecimento.
WORKDIR /workspace

CMD ["hermes"]
