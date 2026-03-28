# Use an official OpenJDK runtime as a parent image
FROM openjdk:17-jdk-slim as builder

# Set the working directory
WORKDIR /app

# Copy the Spring Boot jar file
COPY target/*.jar app.jar

# Use Nginx as a reverse proxy
FROM nginx:alpine

# Remove default nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy nginx configuration file
COPY nginx.conf /etc/nginx/nginx.conf

# Copy the built jar from the builder stage
COPY --from=builder /app/app.jar /app/app.jar

# Expose ports
EXPOSE 80 8080

# Start both Nginx and Spring Boot app
CMD ["/bin/sh", "-c", "java -jar /app/app.jar & nginx -g 'daemon off;'"]
