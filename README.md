# xhyops

## 介绍
个人运维工具项目，用于快速构建一个排查、运维、日常使用的镜像工具。  

## 使用说明
### 构架镜像
+ clone 仓库  

```shell
git clone https://gitee.com/imxhy/xhyops.git
```

+ docker images 构建  
直接使用如下命令即可：

```shell
cd xhyops
docker build -t xhyops:v1 .
```

+ 运行容器  

根据实际情况运行容器：

```shell
docker run --rm -ti xhyops:v1 bash
```

<font color=red>提示：若需要新增命令，可直接修改dockerfile，再次构建即可。
</font> 
