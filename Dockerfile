# Etapa 1: Compilación
FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY go.mod ./
# En un proyecto real con dependencias, aquí iría go.sum y go mod download
RUN go mod download
COPY *.go ./
# CGO_ENABLED=0 genera un binario estático para Alpine
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /main .

# Etapa 2: Imagen final (Alpine pesa ~5MB)
FROM alpine:latest
RUN apk --no-cache add ca-certificates tzdata
WORKDIR /root/
COPY --from=builder /main .
EXPOSE 8080
CMD ["./main"]
