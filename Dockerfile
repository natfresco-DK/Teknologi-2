FROM nginx:alpine
WORKDIR /app
COPY index.html .
CMD ["curl", "-f", "localhost:8080"]
