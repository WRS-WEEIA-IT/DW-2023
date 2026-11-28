FROM node:24-bookworm-slim as builder
# Set the working directory to /app inside the container
WORKDIR /app
# Copy app files
COPY . .
# Install dependencies
RUN yarn
# Build the app
ARG VITE_SUPABASE_URL
ARG VITE_SUPABASE_ANON_KEY
RUN if [ -z "$VITE_SUPABASE_URL" ] || [ -z "$VITE_SUPABASE_ANON_KEY" ]; then \
      echo "VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY must be provided as Docker build arguments." >&2; \
      exit 1; \
    fi && yarn build

# Bundle static assets with nginx
FROM nginx:1.21.0-alpine as production
ENV NODE_ENV production
# Copy built assets from `builder` image
COPY --from=builder /app/dist /usr/share/nginx/html
# Copy Flutter web build (you'll need to add this in your CI/CD pipeline)
COPY ./dw_app_build /usr/share/nginx/flutter_app
# Add your nginx.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Expose port
EXPOSE 80
# Start nginx
CMD ["nginx", "-g", "daemon off;"]