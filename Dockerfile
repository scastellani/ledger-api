# syntax=docker/dockerfile:1
# Multi-stage: the Go toolchain stays in the builder; the runtime image is distroless (no shell, no package manager),
# so there's almost nothing to patch and nothing for an attacker to run. Bases pinned by digest; Dependabot bumps them.
FROM golang:1.27.5-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50 AS build
WORKDIR /src
COPY go.* ./
RUN go mod download
COPY . .
# Static binary (no libc to patch); -trimpath keeps builder paths out of the binary.
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/app .

FROM gcr.io/distroless/static-debian13@sha256:4c2cd1dee442c9a99924a378c7c126fac8fef14771579ef567c3f2bdd7a5122a
COPY --from=build /out/app /app
# Numeric non-root UID so Kubernetes runAsNonRoot can verify it (docs/adr/0001).
USER 10001:10001
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s CMD ["/app", "-healthcheck"]
ENTRYPOINT ["/app"]
