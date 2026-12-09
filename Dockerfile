
FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 10000

CMD ["sh", "-c", "sed -i 's/listen  *80;/listen ${PORT:-10000};/' /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]
