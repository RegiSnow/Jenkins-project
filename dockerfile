FROM nginx:stable-alpine3.24-perl

WORKDIR /app

COPY . .

RUN rm -rf /etc/nginx/conf.d/default.conf

COPY myapp/ /app/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]