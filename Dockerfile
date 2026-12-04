FROM nginx:alpine

# Spaceship Hyperlift routes to APPLICATION_PORT (default 8080).
# Set it under Hyperlift > Environment variables if you need another port.
ENV APPLICATION_PORT=8080

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html 404.html robots.txt sitemap.xml site.webmanifest favicon.svg favicon-32.png apple-touch-icon.png icon-192.png icon-512.png og-image.png /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets
COPY price-drop-tracker /usr/share/nginx/html/price-drop-tracker
COPY return-deadline-tracker /usr/share/nginx/html/return-deadline-tracker
COPY warranty-tracker /usr/share/nginx/html/warranty-tracker
COPY gift-card-tracker /usr/share/nginx/html/gift-card-tracker
COPY store-price-adjustment-policies /usr/share/nginx/html/store-price-adjustment-policies
