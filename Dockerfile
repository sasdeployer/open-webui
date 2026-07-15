FROM mirror.gcr.io/library/node:22-alpine AS builder
# build-time env seeded from .env.example
ENV ANONYMIZED_TELEMETRY=false
ENV CORS_ALLOW_ORIGIN=*
ENV DO_NOT_TRACK=true
ENV ENABLE_MEMORY_SYSTEM_CONTEXT=true
ENV FORWARDED_ALLOW_IPS=*
ENV OLLAMA_BASE_URL=http://localhost:11434
ENV OPENAI_API_BASE_URL=nexlayer-placeholder
ENV OPENAI_API_KEY=nexlayer-placeholder
ENV SCARF_NO_ANALYTICS=true
WORKDIR /app
COPY . .
RUN npm ci
RUN NODE_OPTIONS="--max-old-space-size=4096" npm run build

FROM mirror.gcr.io/library/nginx:alpine
COPY --from=builder /app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
