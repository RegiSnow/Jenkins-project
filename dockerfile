
FROM nginx:stable-alpine3.24-perl

COPY myapp/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
