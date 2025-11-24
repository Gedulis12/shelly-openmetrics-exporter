FROM golang:1.25-alpine AS build

WORKDIR /build
COPY . .
RUN apk add --no-cache git
RUN go mod tidy
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o main

FROM scratch
WORKDIR /app
COPY --from=build /build/main .
EXPOSE 54901
