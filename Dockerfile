# 选择一个轻量级的基础 JDK 镜像
FROM eclipse-temurin:8-jre

# 设置工作目录
WORKDIR /workspace

# 将本地的 Jar 包复制到镜像中
COPY gateway-1.0.jar gateway-1.0.jar

# 暴露应用运行的端口，比如 Spring Boot 默认的 8080
EXPOSE 10080

# 定义容器启动时执行的命令
ENTRYPOINT ["java", "-jar", "gateway-1.0.jar"]