FROM docker.1ms.run/library/alpine:3.23.2
LABEL maintainer="xhy@itzgr.com"
ARG TARGETARCH

# 使用阿里云镜像源
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g' /etc/apk/repositories

# 安装编译工具
RUN apk add --no-cache build-base wget unzip curl

RUN \
  case "$TARGETARCH" in \
    amd64)  MIRROR="https://gh.linuxsb.com/github.com/nodeseeker/tcping/releases/download/v1.8.0/tcping-linux-amd64.zip" ;; \
    arm64)  MIRROR="https://gh.linuxsb.com/github.com/nodeseeker/tcping/releases/download/v1.8.0/tcping-linux-arm64.zip" ;; \
    *)      echo "unsupported architecture"; exit 1 ;; \
  esac && \
  wget "$MIRROR" -O tcping.zip && \
  unzip tcping.zip && \
  mv tcping /usr/local/bin/

RUN wget https://gh.linuxsb.com/github.com/schweikert/fping/releases/download/v5.5/fping-5.5.tar.gz && \
    tar -zxvf fping-5.5.tar.gz && \
    cd fping-5.5/ && \
    ./configure --prefix=/usr/local/fping && \
    make && make install

# 合并所有软件安装步骤（减少镜像层）
RUN apk update && apk upgrade && \
    apk add --no-cache \
    bash bash-doc bash-completion \
    bind-tools bind-tools \
    build-base \
    busybox-extras \
    ca-certificates \
    curl \
    dos2unix \
    ethtool \
    file \
    git \
    helm \
    htop \
    httpie \
    iftop \
    iotop \
    iproute2 \
    iputils \
    jq \
    kubectl \
    logrotate \
    lsof \
    lvm2 \
    man-db man-pages \
    mongodb-tools \
    mtr \
    mysql-client \
    net-tools \
    netcat-openbsd \
    nfs-utils \
    ngrep \
    nmap \
    openssh-client \
    openssl \
    perf \
    postgresql-client \
    procps \
    pv \
    python3 py3-pip \
    redis \
    rsync \
    screen \
    shadow \
    socat \
    strace \
    sudo \
    syslog-ng \
    sysstat \
    tar \
    tcpdump \
    tmux \
    traceroute \
    tree \
    tzdata \
    unzip \
    vim \
    wget \
    yq \
    zip \
    && \
    # 时区配置（更简洁的方式）
    ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && \
    echo "Asia/Shanghai" > /etc/timezone && \
    # 环境配置
    echo "export PS1='[\u@\h \W]\$ '" >> /root/.bashrc && \
    echo "alias ll='ls -alhF --color=auto'" >> /root/.bashrc && \
    echo "alias dff='df -Th'" >> /root/.bashrc && \
    echo "alias du='du -h'" >> /root/.bashrc && \
    echo "alias cp='cp -ia'" >> /root/.bashrc && \
    echo "alias freem='free -m'" >> /root/.bashrc && \
    echo "alias grep='grep --color=auto'" >> /root/.bashrc && \
    echo "alias mv='mv -i'" >> /root/.bashrc && \
    echo "alias rm='rm -i'" >> /root/.bashrc && \
    echo "alias vi='vim'" >> /root/.bashrc && \
    echo "alias watch='watch --color'" >> /root/.bashrc && \
    echo "export TERM=xterm-256color" >> /root/.bashrc && \
    # 清理缓存
    rm -rf /var/cache/apk/* /var/lib/apt/lists/*

# 推荐运行命令（保持容器活跃）
CMD [ "/bin/bash" ]
