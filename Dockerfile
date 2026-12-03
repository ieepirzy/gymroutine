FROM nginxinc/nginx-unprivileged:alpine3.23
# Unprivileged nginx listens on 8080 (not 80) and runs as the image's nginx user.
USER root
# Drop the download tools the upstream image ships; a static site needs neither.
RUN apk del --no-network curl && rm -f /usr/bin/wget
COPY index.html /usr/share/nginx/html/index.html
USER nginx
