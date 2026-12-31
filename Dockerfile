FROM ubuntu:latest

# Install NGINX and remove the package lists to keep the image small
RUN apt-get update \
    && apt-get install -y nginx \
    && rm -rf /var/lib/apt/lists/*

# Remove the default site so it does not conflict with mysite.conf
RUN rm -f /etc/nginx/sites-enabled/default

COPY mysite.conf /etc/nginx/conf.d/mysite.conf
COPY index.html /var/www/mysite/index.html

EXPOSE 80

# Run NGINX in the foreground so the container stays running
ENTRYPOINT ["nginx", "-g", "daemon off;"]
