from flask import Flask, jsonify, render_template_string
import socket
from datetime import datetime

app = Flask(__name__)

VERSION = "v1"
THEME_COLOR = "#2196F3"  # Blue for v1

HTML_TEMPLATE = """
<!DOCTYPE html>
<html>
<head>
    <title>IoT Dashboard {{ version }}</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, {{ color }} 0%, {{ color }}dd 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            max-width: 600px;
            text-align: center;
        }
        h1 {
            color: {{ color }};
            margin: 0 0 10px 0;
            font-size: 2.5em;
        }
        .version {
            display: inline-block;
            background: {{ color }};
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: bold;
            margin-bottom: 20px;
        }
        .info {
            background: #f5f5f5;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
            text-align: left;
        }
        .info-row {
            padding: 8px 0;
            border-bottom: 1px solid #ddd;
        }
        .info-row:last-child {
            border-bottom: none;
        }
        .label {
            font-weight: bold;
            color: #555;
            display: inline-block;
            width: 120px;
        }
        .endpoints {
            margin-top: 20px;
        }
        .endpoint {
            display: inline-block;
            background: {{ color }}22;
            padding: 8px 15px;
            margin: 5px;
            border-radius: 5px;
            color: {{ color }};
            text-decoration: none;
            font-family: monospace;
        }
        .endpoint:hover {
            background: {{ color }}44;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🌐 IoT Dashboard</h1>
        <div class="version">{{ version }}</div>
        <p>{{ description }}</p>
        
        <div class="info">
            <div class="info-row">
                <span class="label">Status:</span>
                <span>✅ Running</span>
            </div>
            <div class="info-row">
                <span class="label">Hostname:</span>
                <span>{{ hostname }}</span>
            </div>
            <div class="info-row">
                <span class="label">Timestamp:</span>
                <span>{{ timestamp }}</span>
            </div>
        </div>
        
        <div class="endpoints">
            <strong>Available Endpoints:</strong><br>
            <a href="/" class="endpoint">GET /</a>
            <a href="/health" class="endpoint">GET /health</a>
        </div>
    </div>
</body>
</html>
"""

@app.route('/')
def home():
    return render_template_string(
        HTML_TEMPLATE,
        version=VERSION,
        color=THEME_COLOR,
        description="Basic IoT monitoring application",
        hostname=socket.gethostname(),
        timestamp=datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    )

@app.route('/health')
def health():
    return jsonify({
        "status": "healthy",
        "version": VERSION,
        "hostname": socket.gethostname(),
        "timestamp": datetime.now().isoformat()
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8888)
