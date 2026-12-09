# ==============================
# Go Backend - Multi-stage build
# ==============================
FROM golang:1.26-alpine AS builder

WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o server ./cmd/server

# ==============================
# Runtime
# ==============================
FROM alpine:3.24

RUN apk add --no-cache ca-certificates postgresql17-client

WORKDIR /app
COPY --from=builder /app/server .
COPY migrations/ ./migrations/
COPY scripts/ ./scripts/

RUN chmod +x /app/scripts/entrypoint.sh /app/scripts/migrate.sh \
    && mkdir -p uploads/staff

EXPOSE 1323

# ヘルスチェック: 30秒ごとに / エンドポイントへ疎通確認
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- http://localhost:1323/ || exit 1

ENTRYPOINT ["/app/scripts/entrypoint.sh"]
