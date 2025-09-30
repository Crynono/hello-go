FROM golang:1.23 AS builder

WORKDIR /app

COPY test-server.go .

RUN CGO_ENABLED=0 GOOS=linux go build -o server test-server.go

FROM alpine:latest

RUN apk --no-cache add ca-certificates wget

COPY --from=builder /app/server /server

EXPOSE 8080

CMD ["/server"]