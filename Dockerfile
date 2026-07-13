# Build the static SvelteKit site.
FROM node:22-alpine AS build

WORKDIR /app

# Corepack provides the pnpm version used to create pnpm-lock.yaml.
RUN corepack enable

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml .npmrc ./
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build

# Serve the adapter-static output with nginx.
FROM nginx:1.27-alpine AS production

COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
