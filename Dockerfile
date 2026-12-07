FROM nginx:alpine

# The portfolio is a static site; Nginx serves the contents of myapp/.
COPY myapp/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
