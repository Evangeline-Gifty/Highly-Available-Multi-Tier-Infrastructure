from flask import Flask
import socket

app = Flask(__name__)

hostname = socket.gethostname()

@app.route("/")
def home():
    return f"""
    <h1>🚀 DevOps Project 9</h1>
    <h2>Highly Available Web Application</h2>
    <p>Response from: <b>{hostname}</b></p>
    """

@app.route("/health")
def health():
    return "Healthy", 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)