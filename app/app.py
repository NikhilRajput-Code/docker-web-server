from flask import Flask, jsonify, request
import platform
import os
import time

app = Flask(__name__)
START_TIME = time.time()

@app.route("/")
def home():
    return jsonify({
        "message": "Docker Web Server is running!",
        "status": "ok"
    })

@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "uptime_seconds": round(time.time() - START_TIME, 2),
        "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    })

@app.route("/api/info")
def info():
    return jsonify({
        "hostname": os.uname().nodename,
        "os": platform.system(),
        "python_version": platform.python_version(),
        "environment": os.environ.get("FLASK_ENV", "production")
    })

@app.route("/api/echo", methods=["POST"])
def echo():
    data = request.get_json(force=True, silent=True) or {}
    return jsonify({"echo": data})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
