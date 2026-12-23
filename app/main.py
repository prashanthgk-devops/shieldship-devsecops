import os
import socket
from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/health")
def health():
    return jsonify({"status": "healthy", "service": "shieldship-api"}), 200

@app.route("/info")
def info():
    return jsonify({
        "service": "shieldship-api",
        "hostname": socket.gethostname(),
        "environment": os.getenv("APP_ENV", "dev"),
        "running_uid": os.getuid(),
    }), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
