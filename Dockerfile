# Claude Code (Remote Control) dev environment for the home Kubernetes clusters.
# Every version is pinned. Bump the ARGs and the tag in the k8s repository together.
FROM debian:13.7-slim

ARG CLAUDE_CODE_VERSION=2.1.346
ARG NODE_MAJOR=24
ARG KUBECTL_VERSION=v1.37.4
ARG HELM_VERSION=v4.3.3
ARG TARGETARCH

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git openssh-client jq less procps ripgrep gnupg \
 && curl -fsSL https://deb.nodesource.com/setup_${NODE_MAJOR}.x | bash - \
 && apt-get install -y --no-install-recommends nodejs \
 && npm install -g @anthropic-ai/claude-code@${CLAUDE_CODE_VERSION} \
 && curl -fsSL -o /usr/local/bin/kubectl https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${TARGETARCH}/kubectl \
 && curl -fsSL https://get.helm.sh/helm-${HELM_VERSION}-linux-${TARGETARCH}.tar.gz | tar xz -C /usr/local/bin --strip-components=1 linux-${TARGETARCH}/helm \
 && chmod 755 /usr/local/bin/kubectl \
 && rm -rf /var/lib/apt/lists/* /root/.npm

RUN useradd --uid 1000 --create-home --shell /bin/bash claude
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

USER 1000
WORKDIR /home/claude
ENV HOME=/home/claude DISABLE_AUTOUPDATER=1
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
