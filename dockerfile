FROM alpine:3.21.3

LABEL maintainer="xhy@itzgr.com"

COPY cmd/fping cmd/tcping /usr/local/bin/

# 使用阿里云镜像源
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g' /etc/apk/repositories

# 合并所有软件安装步骤（减少镜像层）
RUN apk update && apk upgrade && \
    apk add --no-cache \
    bash bash-doc bash-completion \
    ca-certificates \
    build-base \
    curl wget git \
    bind-tools bind-tools dos2unix \
    ethtool htop iftop iotop \
    iproute2 net-tools iputils \
    jq yq \
    lsof lvm2 \
    man-pages man-db \
    mysql-client redis \
    nmap netcat-openbsd nfs-utils \
    openssh-client openjdk17 \
    procps iperf3 \
    python3 py3-pip \
    rsync busybox-extras \
    strace sysstat \
    tar tzdata unzip zip \
    tcpdump traceroute \
    vim tree && \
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

