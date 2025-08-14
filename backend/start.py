#!/usr/bin/env python3
"""
Backend Server Startup Script
This file starts the Flask backend server while app.py handles all routing
"""

import os
from dotenv import load_dotenv
from app import app

# Load environment variables
load_dotenv()

if __name__ == '__main__':
    # Get configuration from environment
    port = int(os.getenv('PORT', 5000))
    debug = os.getenv('NODE_ENV', 'development') == 'development'
    host = os.getenv('HOST', '0.0.0.0')
    
    print(f"🚀 Starting Boss Solution Backend Server...")
    print(f"📍 Host: {host}")
    print(f"🔌 Port: {port}")
    print(f"🐛 Debug Mode: {debug}")
    print(f"🌐 Server will be available at: http://localhost:{port}")
    print(f"📊 Health Check: http://localhost:{port}/health")
    print(f"⚙️  Frontend Config: http://localhost:{port}/api/config/frontend")
    print("-" * 50)
    
    # Start the Flask server
    app.run(
        host=host,
        port=port,
        debug=debug,
        use_reloader=debug
    )
