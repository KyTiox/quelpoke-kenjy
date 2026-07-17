FROM golang:1.22-alpine AS build
WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -o quelpoke .

FROM alpine:3.20
WORKDIR /app
COPY --from=build /app/quelpoke .
EXPOSE 8080
CMD ["./quelpoke"]
