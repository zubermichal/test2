FROM --platform=linux/amd64 kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -yq --no-install-recommends \
      openssh-server \
      openssl \
      sudo \
      ca-certificates \
      curl \
      wget \
      git \
      tmux \
      vim \
      jq \
      python3-pip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -yq --no-install-recommends \
      -o Dpkg::Options::="--force-confdef" \
      -o Dpkg::Options::="--force-confold" \
      kali-linux-headless \
      kali-tools-top10 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -yq --no-install-recommends \
      -o Dpkg::Options::="--force-confdef" \
      -o Dpkg::Options::="--force-confold" \
      kali-tools-information-gathering \
      kali-tools-vulnerability \
      kali-tools-web \
      kali-tools-database \
      kali-tools-passwords \
      seclists && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -yq --no-install-recommends \
      -o Dpkg::Options::="--force-confdef" \
      -o Dpkg::Options::="--force-confold" \
      kali-tools-exploitation \
      kali-tools-post-exploitation \
      kali-tools-sniffing-spoofing \
      kali-tools-fuzzing \
      kali-tools-crypto-stego \
      kali-tools-windows-resources && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -yq --no-install-recommends \
      -o Dpkg::Options::="--force-confdef" \
      -o Dpkg::Options::="--force-confold" \
      kali-tools-reverse-engineering \
      kali-tools-forensics \
      kali-tools-social-engineering \
      kali-tools-voip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/sshd && \
    rm -f /etc/ssh/ssh_host_* && \
    printf "Port 22\nPermitRootLogin yes\nPasswordAuthentication yes\nPubkeyAuthentication yes\n" \
      > /etc/ssh/sshd_config.d/99-root-ssh.conf

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

RUN ROOT_PASS="$(openssl rand -base64 24)" && \
    echo "root:${ROOT_PASS}" | chpasswd && \
    echo "==============================================" && \
    echo "ROOT SSH PASSWORD: ${ROOT_PASS}" && \
    echo "=============================================="

EXPOSE 22
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
