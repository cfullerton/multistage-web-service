# Multistage Web Service

A minimal Go HTTP service packaged with Docker's new multi-stage build support. The compiler stays in the build stage; the final image contains only Alpine Linux and the service binary.

## Build and run

Docker 17.05 or newer is required for the `FROM ... AS` and `COPY --from` instructions.

```sh
docker build -t multistage-web-service .
docker run --rm -p 8080:8080 multistage-web-service
```

Check the service:

```sh
curl http://localhost:8080/health
```

## Image layout

The first stage uses Go 1.9.2 to create a statically linked Linux binary. The second stage starts from Alpine 3.6, copies that artifact, and runs it as an unprivileged user. There is no compiler or source tree in the runtime image.
