from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def home():
    return jsonify(
        message="Welcome to the End-to-End AWS DevOps Platform",
        service="devops-app",
    )


@app.get("/health")
def health():
    return jsonify(status="healthy"), 200


if __name__ == "__main__":
    # Development server only. The container uses Gunicorn.
    app.run(host="0.0.0.0", port=5000, debug=False)
