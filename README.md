# 🚀 Marketing AI Platform

> **Automate. Analyze. Accelerate.** - Your all-in-one marketing growth companion

A sophisticated AI-powered marketing platform designed for SMEs, featuring enterprise-grade authentication, beautiful UI/UX, and comprehensive marketing tools.

## ✨ Features

### 🔐 **Authentication & Security**
- **Clerk Integration**: Enterprise-grade authentication with OAuth support
- **Secure Routes**: Protected dashboard and API endpoints
- **User Management**: Professional user profiles and session handling

### 🎨 **Beautiful User Interface**
- **Notebook Background**: Unique ruled paper design with animated elements
- **Dynamic Animations**: Collision detection, parallax effects, and smooth transitions
- **Responsive Design**: Works perfectly on desktop, tablet, and mobile
- **Modern Typography**: Inter and Poppins fonts for professional appearance

### 🧠 **AI-Powered Marketing Tools**
- **Content Generation**: AI-driven social media posts, emails, and ad copy
- **Campaign Management**: Comprehensive campaign planning and tracking
- **Analytics Dashboard**: Performance metrics and insights
- **Multi-Platform Support**: Facebook, Instagram, Twitter, LinkedIn, TikTok

### 🗄️ **Database & Backend**
- **Supabase Integration**: PostgreSQL database with Row Level Security
- **Flask Backend**: Python-based API with Clerk authentication
- **Real-time Updates**: Live data synchronization
- **Scalable Architecture**: Built for production use

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │    Backend      │    │    Database     │
│   (React/Vite)  │◄──►│   (Flask)       │◄──►│   (Supabase)    │
│                 │    │                 │    │                 │
│ • Clerk Auth    │    │ • Clerk SDK     │    │ • PostgreSQL    │
│ • Beautiful UI  │    │ • Protected API │    │ • RLS Policies  │
│ • Animations    │    │ • User Sync     │    │ • Real-time     │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- Python 3.8+
- Supabase account
- Clerk account

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd FR-Hackathon
```

### 2. Frontend Setup
```bash
cd frontend

# Install dependencies
npm install

# Create environment file
cp env.example .env

# Edit .env with your Clerk publishable key
# VITE_CLERK_PUBLISHABLE_KEY=pk_test_your_actual_key_here

# Start development server
npm run dev
```

### 3. Backend Setup
```bash
cd backend

# Create virtual environment
python -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Create environment file
cp env.example .env

# Edit .env with your Clerk secret key
# CLERK_SECRET_KEY=sk_test_your_actual_key_here

# Start backend server
python start.py
```

### 4. Database Setup
1. **Go to [Supabase Dashboard](https://supabase.com/dashboard)**
2. **Create a new project**
3. **Go to SQL Editor**
4. **Run the migration script**: `database/migrate_to_clerk.sql`

## 🔑 Environment Variables

### Frontend (`.env`)
```bash
VITE_CLERK_PUBLISHABLE_KEY=pk_test_your_key_here
VITE_BACKEND_URL=http://localhost:5000
VITE_APP_NAME=Marketing AI Platform
```

### Backend (`.env`)
```bash
CLERK_SECRET_KEY=sk_test_your_key_here
DATABASE_URL=postgresql://username:password@localhost:5432/dbname
FLASK_ENV=development
PORT=5000
```

## 🎯 Current Status

### ✅ **Completed Features**
- [x] **Clerk Authentication Integration**
- [x] **Beautiful Login Page** with notebook background
- [x] **Dynamic Animated Components** with collision detection
- [x] **Protected Dashboard** with user management
- [x] **Backend API** with Clerk token verification
- [x] **Database Schema** optimized for Clerk
- [x] **Responsive Design** for all devices
- [x] **Loading States** and smooth UX

### 🚧 **In Development**
- [ ] **Marketing Dashboard** features
- [ ] **AI Content Generation** tools
- [ ] **Campaign Management** interface
- [ ] **Analytics Visualization** charts
- [ ] **Social Media Integration** APIs

### 📋 **Planned Features**
- [ ] **Multi-language Support**
- [ ] **Advanced Analytics**
- [ ] **Team Collaboration**
- [ ] **API Integrations** (Google Ads, Facebook Ads, etc.)
- [ ] **Mobile App** (React Native)

## 🎨 UI Components

### Login Page
- **Notebook Background**: Ruled paper design with soft blue lines
- **Animated Icons**: Marketing-related icons that move and collide
- **Clerk SignIn**: Professional authentication component
- **Responsive Layout**: Works on all screen sizes

### Dashboard
- **Professional Header**: User info and navigation
- **Protected Routes**: Only accessible after authentication
- **Loading States**: Smooth transitions and feedback
- **Modern Design**: Clean, professional appearance

## 🔧 Technical Details

### Frontend Stack
- **React 18** with TypeScript
- **Vite** for fast development
- **Tailwind CSS** for styling
- **Framer Motion** for animations
- **Clerk React** for authentication
- **React Router** for navigation

### Backend Stack
- **Flask** web framework
- **Clerk Python SDK** for authentication
- **Flask-CORS** for cross-origin requests
- **PostgreSQL** with Supabase
- **Row Level Security** for data protection

### Database Schema
- **Users**: Clerk integration with marketing preferences
- **Brand Profiles**: Company and brand information
- **Social Accounts**: Multi-platform social media integration
- **Content**: AI-generated marketing materials
- **Campaigns**: Marketing campaign management
- **Analytics**: Performance tracking and metrics

## 🧪 Testing

### Authentication Flow
1. **Visit `/login`** - See beautiful notebook background
2. **Sign in with Clerk** - Professional authentication
3. **Redirect to `/dashboard`** - Protected user area
4. **Test protected routes** - Verify security

### API Endpoints
- `GET /health` - Backend status
- `GET /api/user/profile` - User profile (protected)
- `POST /api/user/sync` - User synchronization (protected)
- `GET /api/campaigns` - Campaign data (protected)
- `GET /api/analytics` - Analytics data (protected)

## 🚀 Deployment

### Frontend (Vercel/Netlify)
```bash
cd frontend
npm run build
# Deploy dist/ folder
```

### Backend (Railway/Render)
```bash
cd backend
# Set production environment variables
# Deploy with requirements.txt
```

### Database (Supabase)
- **Production project** in Supabase dashboard
- **Environment variables** updated for production
- **Database migrations** applied

## 🤝 Contributing

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/amazing-feature`
3. **Commit your changes**: `git commit -m 'Add amazing feature'`
4. **Push to the branch**: `git push origin feature/amazing-feature`
5. **Open a Pull Request**

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Clerk** for enterprise authentication
- **Supabase** for database and real-time features
- **Tailwind CSS** for beautiful styling
- **Framer Motion** for smooth animations

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/yourusername/yourrepo/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/yourrepo/discussions)
- **Email**: your.email@example.com

---

**Built with ❤️ for the marketing community**

*Automate your marketing. Analyze your performance. Accelerate your growth.* 🚀✨
