from flask import Flask, request, jsonify
from flask_cors import CORS
import os
from functools import wraps

# Try to import Clerk SDK with fallback
try:
    from clerk_sdk_python import Clerk
    CLERK_AVAILABLE = True
except ImportError:
    try:
        # Alternative import path
        from clerk import Clerk
        CLERK_AVAILABLE = True
    except ImportError:
        CLERK_AVAILABLE = False
        print("Warning: Clerk SDK not available. Authentication will not work.")

app = Flask(__name__)
CORS(app, origins=[
    "http://localhost:3000",  # Development
    "https://yourdomain.com"  # Production
])

# Initialize Clerk only if available
if CLERK_AVAILABLE:
    try:
        clerk = Clerk(secret_key=os.getenv('CLERK_SECRET_KEY'))
        print("Clerk initialized successfully")
    except Exception as e:
        print(f"Error initializing Clerk: {e}")
        CLERK_AVAILABLE = False
else:
    clerk = None

# Clerk token verification middleware
def verify_clerk_token(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if not CLERK_AVAILABLE:
            return jsonify({'error': 'Clerk authentication not available'}), 500
        
        auth_header = request.headers.get('Authorization')
        if not auth_header or not auth_header.startswith('Bearer '):
            return jsonify({'error': 'No valid token'}), 401
        
        token = auth_header.split(' ')[1]
        try:
            # Verify token with Clerk
            claims = clerk.verify_token(token)
            request.user_id = claims['sub']  # Clerk user ID
            return f(*args, **kwargs)
        except Exception as e:
            return jsonify({'error': 'Invalid token'}), 401
    
    return decorated_function

# Health check endpoint
@app.route('/health', methods=['GET'])
def health_check():
    return jsonify({
        'status': 'healthy', 
        'service': 'marketing-ai-backend',
        'clerk_available': CLERK_AVAILABLE
    })

# Protected route example - user profile
@app.route('/api/user/profile', methods=['GET'])
@verify_clerk_token
def get_user_profile():
    user_id = request.user_id
    # Fetch user data from Supabase using user_id
    return jsonify({'user_id': user_id, 'message': 'Profile retrieved successfully'})

# User sync endpoint - sync Clerk user with Supabase
@app.route('/api/user/sync', methods=['POST'])
@verify_clerk_token
def sync_user():
    user_id = request.user_id
    
    try:
        # Get user data from Clerk
        clerk_user = clerk.users.get_user(user_id)
        
        # Here you would:
        # 1. Check if user exists in Supabase
        # 2. If not, create new user record
        # 3. If yes, update existing record
        
        return jsonify({
            'status': 'synced',
            'user_id': user_id,
            'message': 'User synchronized successfully'
        })
    except Exception as e:
        return jsonify({'error': 'Failed to sync user', 'details': str(e)}), 500

# Marketing platform specific endpoints (protected)
@app.route('/api/campaigns', methods=['GET'])
@verify_clerk_token
def get_campaigns():
    user_id = request.user_id
    # Fetch campaigns for the authenticated user
    return jsonify({
        'user_id': user_id,
        'campaigns': [],
        'message': 'Campaigns endpoint - to be implemented'
    })

@app.route('/api/analytics', methods=['GET'])
@verify_clerk_token
def get_analytics():
    user_id = request.user_id
    # Fetch analytics for the authenticated user
    return jsonify({
        'user_id': user_id,
        'analytics': {},
        'message': 'Analytics endpoint - to be implemented'
    })

if __name__ == '__main__':
    app.run(debug=True)
