FROM nginx:stable-alpine3.24-perl

WORKDIR /app

COPY . .

RUN rm -rf /etc/nginx/conf.d/default.conf

COPY myapp/ /app/

EXPOSE 8000

CMD ["nginx", "-g", "daemon off;"]