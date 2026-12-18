FROM ghcr.io/eooce/python:latest
WORKDIR /app
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh
EXPOSE 3000
CMD ["sh", "/app/start.sh"]
