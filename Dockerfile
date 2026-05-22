FROM node:20-alpine

# Install dependencies
RUN apk add --no-cache git bash sed python3 make g++

WORKDIR /app

# 1. Clone AFFiNE repository
RUN git clone https://github.com/toeverything/AFFiNE.git .

# 2. Copy your branding files into the project
# (You must have ./branding in your Docker build context)
COPY branding ./branding

# 3. Replace branding assets (example: overwrite files)
# Adjust paths depending on what you want to replace
RUN if [ -d "./branding" ]; then \
      cp -rf ./branding/* ./apps/ && \
      echo "Branding files applied"; \
    fi

# 4. Replace all occurrences of "AFFiNE" -> "Brand"
# (careful: this is global and irreversible in build layer)
RUN grep -rl "AFFiNE" . \
    | xargs sed -i 's/AFFiNE/Zil Distribution Hub/g' || true

# 5. Install pnpm (required by AFFiNE)
RUN corepack enable && corepack prepare pnpm@latest --activate

# 6. Install dependencies
RUN pnpm install

# 7. Build the project
RUN pnpm build

# 8. Run production server (adjust if AFFiNE changes entrypoint)
CMD ["pnpm", "start"]