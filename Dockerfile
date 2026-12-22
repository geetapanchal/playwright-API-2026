# Step 1: Use Microsoft Playwright base image
FROM mcr.microsoft.com/playwright:v1.65.1-noble

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy dependency files
COPY package.json package-lock.json ./

# Step 4: Install project dependencies
RUN npm ci

# Step 5: Copy Playwright project files
COPY . .

# Step 6: Default command
CMD ["npx", "playwright", "test"]