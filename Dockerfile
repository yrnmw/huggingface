# 使用基础镜像
FROM debian:latest

# 安装必要的工具
RUN apt-get update && apt-get install -y \
    wget \
    tar \
    unzip

# 下载并解压
RUN wget https://github.com/rustfs/rustfs/releases/download/1.0.0-beta.8/rustfs-linux-x86_64-gnu-latest.zip \
    && unzip rustfs-linux-x86_64-gnu-latest.zip \
    && chmod +x rustfs

RUN mkdir /data
RUN chmod 777 /data

EXPOSE 9001

# 启动
CMD ["sh", "-c", "./rustfs \/data"]
