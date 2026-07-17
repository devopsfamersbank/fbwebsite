# ---- build stage ----
FROM node:20-bookworm-slim AS build

WORKDIR /app

# copy package manifests first
COPY package*.json ./

# install ALL deps for build
RUN npm ci

# copy source
COPY . .

# build app
RUN npm run build

# ---- production stage ----
FROM node:20-bookworm-slim AS production

WORKDIR /app

# install static server
RUN npm i -g serve

# copy build output
COPY --from=build /app/build ./build

ENV PORT=1824

EXPOSE 1824

CMD ["serve", "-s", "build", "--listen", "tcp://0.0.0.0:1824"]