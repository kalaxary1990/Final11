FROM golang:1.22.0

WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . ./
RUN CGO_ENABLE=0 GOOS=linux GOARCH=amd64 go build -o /app/main
RUN chmod +x /app/main
CMD ["/app/main"]