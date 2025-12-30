# Use the latest minimal Alpine image
FROM alpine:latest

# Install openssl (required for the script)
RUN apk add --no-cache openssl

# Set the working directory
WORKDIR /app

# Copy the script into the container
COPY check_cert_expiration.sh .

# Ensure the script is executable
RUN chmod +x check_cert_expiration.sh

# Create a mount point for certificates
# You would mount your Let's Encrypt folder here at runtime
VOLUME ["/etc/letsencrypt"]

# Default entrypoint
ENTRYPOINT ["./check_cert_expiration.sh"]