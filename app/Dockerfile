
# Use a specific lightweight NGINX version
FROM nginx:1.30.8-alpine-slim

# Accept a Git commit identifier during the build
ARG BUILD_SHA=local

# Copy our NGINX configuration and webpage
COPY app/nginx.conf /etc/nginx/nginx.conf
COPY app/index.html /usr/share/nginx/html/index.html

# Insert the build identifier into the webpage
RUN sed -i "s/__BUILD_SHA__/${BUILD_SHA}/g" \
    /usr/share/nginx/html/index.html

# Run NGINX without root privileges
USER nginx

# Document the port used by NGINX
EXPOSE 8080

# Check whether the web server is responding
HEALTHCHECK --interval=10s --timeout=2s \
    --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null \
    http://127.0.0.1:8080/healthz || exit 1

# Start NGINX and keep it running
CMD ["nginx", "-g", "daemon off;"]
