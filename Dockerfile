FROM nginx:alpine

COPY ./assets/css/ /usr/share/nginx/html/assets/css/
COPY ./index.html /usr/share/nginx/html/
COPY ./.dockerignore /usr/share/nginx/html/

HEALTHCHECK --interval=30s --timeout=3s \
    CMD wget -qO- http://localhost:80/ > /dev/null || exit 1