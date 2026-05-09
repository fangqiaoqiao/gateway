# 选择一个轻量级的基础 JDK 镜像
FROM eclipse-temurin:8-jre

# 设置时区为中国时区（解决 Oracle 连接时的时区问题）
# 1. 安装 tzdata 包（如果镜像中没有）
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y tzdata

# 2. 设置环境变量 TZ 为中国时区
ENV TZ=Asia/Shanghai

# 3. 创建时区软链接（使系统时区生效）
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# 设置工作目录
WORKDIR /workspace

# 将本地的 Jar 包复制到镜像中
COPY gateway-1.0.jar gateway-1.0.jar

# 暴露应用运行的端口，比如 Spring Boot 默认的 8080
EXPOSE 10080

# 定义容器启动时执行的命令
ENTRYPOINT ["java", "-jar", "gateway-1.0.jar"]