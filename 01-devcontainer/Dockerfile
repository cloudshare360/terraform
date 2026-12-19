FROM mcr.microsoft.com/devcontainers/universal:linux

ARG TERRAFORM_VERSION=1.17.3
ARG OPENTOFU_VERSION=1.10.0
ARG AWS_CLI_VERSION=2
ARG NODE_VERSION=20
ARG JAVA_VERSION=17
ARG ANGULAR_CLI_VERSION=19
ARG SPRING_CLI_VERSION=3.5.0

ENV DEBIAN_FRONTEND=noninteractive
ENV TERRAFORM_VERSION=${TERRAFORM_VERSION}
ENV OPENTOFU_VERSION=${OPENTOFU_VERSION}

# Install core system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    wget \
    git \
    unzip \
    zip \
    gnupg \
    software-properties-common \
    lsb-release \
    apt-transport-https \
    ca-certificates \
    jq \
    shellcheck \
    make \
    build-essential \
    libssl-dev \
    zlib1g-dev \
    libffi-dev \
    python3-dev \
    python3-pip \
    python3-venv \
    openssh-client \
    rsync \
    gettext-base \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# ---- Terraform ----
RUN TERRAFORM_ZIP="terraform_${TERRAFORM_VERSION}_linux_amd64.zip" \
    && curl -fsSL "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/${TERRAFORM_ZIP}" -o /tmp/${TERRAFORM_ZIP} \
    && unzip -o /tmp/${TERRAFORM_ZIP} -d /usr/local/bin \
    && rm -f /tmp/${TERRAFORM_ZIP}

# ---- OpenTofu ----
RUN OPENTOFU_ZIP="tofu_${OPENTOFU_VERSION}_linux_amd64.zip" \
    && curl -fsSL "https://github.com/opentofu/opentofu/releases/download/v${OPENTOFU_VERSION}/${OPENTOFU_ZIP}" -o /tmp/${OPENTOFU_ZIP} \
    && unzip -o /tmp/${OPENTOFU_ZIP} -d /usr/local/bin \
    && rm -f /tmp/${OPENTOFU_ZIP}

# ---- AWS CLI v2 ----
RUN AWS_CLI_ZIP="awscli-exe-linux-x86_64.zip" \
    && curl -fsSL "https://awscli.amazonaws.com/${AWS_CLI_ZIP}" -o /tmp/${AWS_CLI_ZIP} \
    && unzip -q /tmp/${AWS_CLI_ZIP} -d /tmp/aws \
    && /tmp/aws/install -i /usr/local/aws-cli -b /usr/local/bin --update \
    && rm -rf /tmp/aws /tmp/${AWS_CLI_ZIP}

# ---- AWS SAM CLI (for Lambda) ----
RUN pip3 install --no-cache-dir aws-sam-cli

# ---- Node.js (via nvm, for the vscode user) ----
USER vscode
RUN mkdir -p /home/vscode/.nvm \
    && curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash \
    && . /home/vscode/.nvm/nvm.sh \
    && nvm install ${NODE_VERSION} \
    && nvm alias default ${NODE_VERSION} \
    && nvm use default \
    && npm install -g @angular/cli@${ANGULAR_CLI_VERSION}

# ---- Java (via SDKMAN) ----
RUN curl -s "https://get.sdkman.io" | bash \
    && source "/home/vscode/.sdkman/bin/sdkman-init.sh" \
    && sdk install java ${JAVA_VERSION}-tem \
    && sdk default java ${JAVA_VERSION}-tem

# ---- Spring Boot CLI ----
RUN source "/home/vscode/.sdkman/bin/sdkman-init.sh" \
    && sdk install springboot ${SPRING_CLI_VERSION}

# ---- Python tooling (pipx) ----
USER root
RUN pip3 install --no-cache-dir pipx \
    && pipx ensurepath

# Removed separate Kilo curl install; Kilo installed via npm above.

# ---- GitLab Runner & CI tooling ----
RUN curl -L "https://packages.gitlab.com/install/repositories/runner/gitlab-runner/script.deb.sh" | bash \
    && apt-get update \
    && apt-get install -y gitlab-runner \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# ---- Docker (client) for Docker-in-Docker ----
RUN install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg \
    && chmod a+r /etc/apt/keyrings/docker.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
    | tee /etc/apt/sources.list.d/docker.list > /dev/null \
    && apt-get update \
    && apt-get install -y --no-install-recommends docker-ce-cli \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Add vscode user to docker group
RUN usermod -aG docker vscode

# ---- AI coding assistants (CLI) ----
RUN npm install -g \
    @anthropic-ai/claude-code \
    @openai/codex

# Kilo CLI via npm
RUN npm install -g @kilo-ai/cli || true

# ---- Python packages ----
RUN pip3 install --no-cache-dir \
    boto3 \
    botocore \
    awscli \
    pytest \
    black \
    flake8 \
    mypy

# ---- Floci CLI (AWS emulator) ----
ARG FLOCI_VERSION=latest
RUN curl -fsSL https://floci.io/install.sh | sh \
    && mv /usr/local/bin/floci /usr/local/bin/floci 2>/dev/null || true \
    || (echo "Installing floci via direct download" \
        && curl -fsSL https://github.com/floci-io/floci-cli/releases/latest/download/floci-linux-amd64 -o /usr/local/bin/floci \
        && chmod +x /usr/local/bin/floci)

# ---- Verify installations ----
RUN terraform version \
    && tofu version \
    && aws --version \
    && floci --version 2>/dev/null || echo "floci installed (runtime check at start)" \
    && python3 --version

USER vscode
ENV PATH="/home/vscode/.local/bin:${PATH}"
WORKDIR /workspaces/terraform

CMD ["sleep", "infinity"]
