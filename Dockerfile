# ---------- Stage 1: build the web UI ----------
FROM node:24-bookworm AS ui
WORKDIR /src/ui
COPY app/ui/package.json app/ui/yarn.lock ./
RUN yarn install --frozen-lockfile
COPY app/ui/ ./
RUN yarn build

# ---------- Stage 2: build the Go binary ----------
FROM golang:1.26.0-bookworm AS build
WORKDIR /src
COPY app/go.mod app/go.sum ./
RUN go mod download
COPY app/ ./
COPY --from=ui /src/ui/build ./ui/build
RUN CGO_ENABLED=1 go build -ldflags="-s -w -X main.Mode=prod" -o /out/gotify app.go \
 && mkdir -p /out/data

# ---------- Stage 3: run it ----------
FROM gcr.io/distroless/base-debian12:nonroot
WORKDIR /app
COPY --from=build /out/gotify /app/gotify
COPY --from=build --chown=nonroot:nonroot /out/data /app/data
ENV GOTIFY_SERVER_PORT=8080
EXPOSE 8080
USER nonroot:nonroot
ENTRYPOINT ["/app/gotify"]