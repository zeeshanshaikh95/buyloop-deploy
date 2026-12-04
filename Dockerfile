FROM nginx:alpine

# Spaceship Hyperlift routes to APPLICATION_PORT (default 8080).
# Set it under Hyperlift > Environment variables if you need another port.
ENV APPLICATION_PORT=8080

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html /usr/share/nginx/html/index.html
