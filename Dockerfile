FROM golang:1.9.2-alpine AS build

WORKDIR /go/src/service
COPY main.go .
RUN CGO_ENABLED=0 GOOS=linux go build -o /service main.go

FROM alpine:3.6
RUN adduser -D -u 10001 service
COPY --from=build /service /service
USER service
EXPOSE 8080
ENTRYPOINT ["/service"]
