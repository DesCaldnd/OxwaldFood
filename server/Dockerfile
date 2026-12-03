# syntax=docker/dockerfile:1

FROM golang:1.26-alpine AS builder

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o /out/oxwaldfood-server ./cmd/server

FROM alpine:3.21

RUN apk add --no-cache ca-certificates tzdata \
    && adduser -D -u 10001 oxwaldfood \
    && mkdir -p /data/images \
    && chown -R oxwaldfood:oxwaldfood /data

COPY --from=builder /out/oxwaldfood-server /usr/local/bin/oxwaldfood-server

USER oxwaldfood
ENV LISTEN_ADDR=:8080 \
    DATA_DIR=/data

EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/oxwaldfood-server"]
