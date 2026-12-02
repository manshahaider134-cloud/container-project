FROM nginx:1.16
RUN apk upgrade --no-cache
COPY index.html /usr/share/nginx/html/index.html
