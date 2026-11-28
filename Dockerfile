FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY video/ /usr/share/nginx/html/video/

EXPOSE 80

# 127.0.0.1, nunca localhost: no Alpine localhost resolve para ::1 primeiro
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/health || exit 1
