# Import modules for creating an HTTP server and enabling TLS encryption.
import http.server
import ssl

# Define the server address and listening port.
server_address = ('localhost', 8443)

# Create an HTTP server using the SimpleHTTPRequestHandler.
# This handler serves files from the current working directory.
httpd = http.server.HTTPServer(
    server_address,
    http.server.SimpleHTTPRequestHandler
)

# Create a TLS server context.
context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)

# Load the server certificate and its corresponding private key.
context.load_cert_chain('certs/myapp.crt', 'certs/myapp.key')

# Wrap the server socket with TLS to enable secure HTTPS connections.
httpd.socket = context.wrap_socket(
    httpd.socket,
    server_side=True
)

# Display a message indicating that the HTTPS server is running.
print("Server running on https://localhost:8443")

# Keep the server running and listening for incoming client requests.
httpd.serve_forever()