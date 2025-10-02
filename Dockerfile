FROM alpine:latest

RUN apk add --no-cache curl unzip

# Скачиваем и устанавливаем Xray
RUN curl -L https://github.com/XTLS/Xray-core/releases/download/v1.8.4/Xray-linux-64.zip -o xray.zip && \
    unzip xray.zip && \
    chmod +x xray && \
    mv xray /usr/local/bin/ && \
    rm xray.zip

# Создаем папку для конфигов
RUN mkdir -p /etc/xray/

# Копируем конфиг
COPY config.json /etc/xray/config.json

# Открываем порт
EXPOSE 8080

# Запускаем Xray
CMD ["xray", "run", "-config", "/etc/xray/config.json"]
