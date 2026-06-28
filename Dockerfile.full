#==================== 配置基础信息 ====================
FROM js.linuxsb.com/library/alpine:3.24.1
LABEL maintainer="xhy@itzgr.com"
ARG TARGETARCH

# 设置时区为亚洲/上海（东八区 UTC+8）
ENV TZ=Asia/Shanghai

#==================== 配置镜像信息 ====================
LABEL org.opencontainers.image.title="xhybaseos-alpine:3.24.1" \
 org.opencontainers.image.description="Alpine:3.24.1 Base OS Image" \
 org.opencontainers.image.version="1.0.0" \
 org.opencontainers.image.authors="xhy"

#==================== 配置阿里云源 ====================
RUN echo "https://mirrors.aliyun.com/alpine/v3.24/main" > /etc/apk/repositories \
 && echo "https://mirrors.aliyun.com/alpine/v3.24/community" >> /etc/apk/repositories

#==================== 配置 pip 镜像源 ====================
RUN mkdir -p /root/.pip \
 && echo -e "[global]\nindex-url = http://mirrors.aliyun.com/pypi/simple/\n\n[install]\ntrusted-host = mirrors.aliyun.com" > /root/.pip/pip.conf

#==================== 下载外部工具（tcping + yq Go版）====================
RUN apk add --no-cache wget unzip curl && \
 mkdir -p /tcmp

# tcping（架构自适应）
WORKDIR /tcmp
RUN case "$TARGETARCH" in \
 amd64) MIRROR="https://gh.linuxsb.com/github.com/nodeseeker/tcping/releases/download/v1.8.0/tcping-linux-amd64.zip" ;; \
 arm64) MIRROR="https://gh.linuxsb.com/github.com/nodeseeker/tcping/releases/download/v1.8.0/tcping-linux-arm64.zip" ;; \
 *) echo "unsupported architecture"; exit 1 ;; \
 esac && \
 wget "$MIRROR" -O tcping.zip && \
 unzip tcping.zip && \
 mv tcping /usr/local/bin/ && \
 rm -f tcping.zip

# yq Go 版（替换 Alpine 自带的 Python 版 yq，后者不支持 yq eval 语法）
# 来源: https://github.com/mikefarah/yq
RUN case "$TARGETARCH" in \
 amd64) YQ_ARCH="amd64" ;; \
 arm64) YQ_ARCH="arm64" ;; \
 *) echo "unsupported architecture"; exit 1 ;; \
 esac && \
 wget "https://gh.linuxsb.com/github.com/mikefarah/yq/releases/download/v4.53.3/yq_linux_${YQ_ARCH}" \
 -O /usr/local/bin/yq && \
 chmod +x /usr/local/bin/yq

#==================== 安装所有运维工具 ====================
RUN apk update && apk upgrade && \
 apk add --no-cache \
 bash bash-completion \
 bat \
 bind-tools \
 build-base \
 busybox-extras \
 ca-certificates \
 curl \
 dos2unix \
 ethtool \
 file \
 fping \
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
 lsof \
 mongodb-tools \
 mtr \
 mysql-client \
 net-tools \
 netcat-openbsd \
 ngrep \
 nmap \
 openssh-client \
 openssl \
 postgresql-client \
 procps \
 pv \
 python3 py3-pip \
 redis \
 rsync \
 screen \
 shadow \
 socat \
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
 zip \
 && \
 # 时区配置
 ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && \
 echo "Asia/Shanghai" > /etc/timezone && \
 # 清理缓存（减小镜像体积 ~30-50MB）
 rm -rf /var/cache/apk/* /tmp/* /tcmp

#==================== 配置环境信息 ====================
RUN curl -fsSL https://down.linuxsb.com/myoptions/myshellinit/my_Bashrc_Diy01_v1 >> /etc/profile.d/custom_bash.sh \
 && curl -fsSL -o /root/.vimrc \
 https://down.linuxsb.com/myoptions/myshellinit/my_Vimrc_Diy01_v2 \
 && chmod 644 /etc/profile.d/custom_bash.sh \
 && chmod 644 /root/.vimrc

#==================== 配置登录信息 ====================
RUN echo 'source /etc/profile.d/custom_bash.sh' >> /root/.bashrc

WORKDIR /root

CMD ["/bin/bash", "-l"]
