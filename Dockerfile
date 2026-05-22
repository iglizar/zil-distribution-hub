FROM node:20-alpine

# Install dependencies
RUN apk add --no-cache git bash sed python3 make g++

WORKDIR /app

# Clone the AFFiNE repository
RUN git clone https://github.com/toeverything/AFFiNE.git .

# Copy branding files into the project
COPY branding ./branding

# Replace branding assets (adjust paths as needed)
RUN if [ -d "./branding" ]; then \
      cp -rf ./branding/* ./apps/ && \
      echo "Branding files applied"; \
    fi

# Replace all occurrences of "AFFiNE" with "Brand"
RUN grep -rl "AFFiNE" . \
    | xargs sed -i 's/AFFiNE/Zil Distribution Hub/g' || true

# Install dependencies
RUN yarn install --immutable

# Build using correct workspace command
RUN yarn workspace affine build --deps

# Start the app (adjust if AFFiNE has a different start script)
CMD ["yarn", "start"]