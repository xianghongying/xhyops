# xhyops

## 介绍
个人运维工具项目，用于快速构建一个排查、运维、日常使用的镜像工具。  

## 使用说明
### clone 仓库

```shell
git clone https://github.com/xianghongying/xhyops.git
```

### 镜像构建
*   创建并启用支持缓存的新构建器
```shell
docker buildx create \
  --name multiarch-builder \
  --driver docker-container \
  --driver-opt "image=moby/buildkit:latest" \
  --driver-opt "env.BUILDKITD_FLAGS=--oci-worker-no-process-sandbox" \
  --use \
  --bootstrap
```

*   检查 builder 状态
```shell
docker buildx ls
```

*   执行构建命令（使用新构建器）
```shell
cd xhyops

docker buildx build \
  --platform linux/amd64,linux/arm64 \
  --cache-from=type=local,src=/root/.buildx-cache \
  --cache-to=type=local,dest=/root/.buildx-cache,mode=max \
  -t registry.cn-hangzhou.aliyuncs.com/xhyimages/xhyops-mini:v2.3.0 \
  --push .
```

<font color=red style="background: #FFF8DC">**提示**：切换为 Dockerfile.all 可构建全量的运维镜像。</font> 

### 运行容器  

根据实际情况运行容器：

```shell
docker run --rm -ti registry.cn-hangzhou.aliyuncs.com/xhyimages/xhyops-mini:v2.3.0 bash
```

<font color=red>提示：若需要新增命令，可直接修改dockerfile，再次构建即可。
</font> 
