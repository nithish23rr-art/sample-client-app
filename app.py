import os
import logging
from datetime import datetime
from flask import Flask, render_template, jsonify

# Logging setup (for Log Aggregator testing)
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s"
)
logger = logging.getLogger("sample-client-app")

app = Flask(__name__)

# Mock request counter for monitoring/Prometheus testing
REQUEST_COUNT = 0


@app.route("/")
def home():
    global REQUEST_COUNT
    REQUEST_COUNT += 1
    logger.info("Home page accessed - total requests: %s", REQUEST_COUNT)
    return render_template(
        "index.html",
        app_env=os.getenv("APP_ENV", "production"),
        request_count=REQUEST_COUNT,
        timestamp=datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S UTC")
    )


@app.route("/health")
def health():
    """Used by Docker HEALTHCHECK, Kubernetes Liveness/Readiness probes & Nginx"""
    return jsonify({"status": "healthy", "service": "sample-client-app"}), 200


@app.route("/metrics")
def metrics():
    """Simple Prometheus-style metrics endpoint"""
    body = f"""# HELP app_requests_total Total HTTP requests handled
# TYPE app_requests_total counter
app_requests_total {REQUEST_COUNT}
"""
    return body, 200, {"Content-Type": "text/plain; version=0.0.4"}


if __name__ == "__main__":
    port = int(os.getenv("PORT", 5000))
    logger.info("Starting app on port %s", port)
    app.run(host="0.0.0.0", port=port)
