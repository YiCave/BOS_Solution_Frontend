# Boss Solution Frontend

A modern, responsive marketing AI platform built with React, TypeScript, and Tailwind CSS.

## Features

- 🎨 Modern, responsive design with smooth animations
- 🔐 Google OAuth integration for secure authentication
- 📱 Fully responsive for desktop, tablet, and mobile
- 🎭 Framer Motion animations for enhanced UX
- 🎨 Tailwind CSS for styling
- ⚡ Vite for fast development and building

## Prerequisites

- Node.js 18+ 
- npm or yarn

## Setup Instructions

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Configure Google OAuth**
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Create a new project or select existing one
   - Enable Google+ API
   - Go to "Credentials" → "Create Credentials" → "OAuth 2.0 Client IDs"
   - Set application type to "Web application"
   - Add authorized redirect URIs: `http://localhost:3000`
   - Copy your Client ID

3. **Update Google Client ID**
   - Open `src/main.tsx`
   - Replace `"your-google-oauth-client-id-here"` with your actual Client ID

4. **Start Development Server**
   ```bash
   npm run dev
   ```

5. **Open Browser**
   - Navigate to `http://localhost:3000`
   - You should see the login page

## Project Structure

```
src/
├── pages/
│   ├── LoginPage.tsx    # Main login page with Google OAuth
│   └── Dashboard.tsx    # Placeholder dashboard
├── App.tsx              # Main app component with routing
├── main.tsx             # Entry point
└── index.css            # Global styles and Tailwind imports
```

## Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build
- `npm run lint` - Run ESLint

## Technologies Used

- **React 18** - UI library
- **TypeScript** - Type safety
- **Vite** - Build tool and dev server
- **Tailwind CSS** - Utility-first CSS framework
- **Framer Motion** - Animation library
- **React Router** - Client-side routing
- **Google OAuth** - Authentication
- **Lucide React** - Icon library

## Customization

### Colors
Edit `tailwind.config.js` to customize the color scheme and branding.

### Fonts
The app uses Inter and Poppins fonts. You can change these in `index.html` and `tailwind.config.js`.

### Animations
Modify animation parameters in `tailwind.config.js` and individual components using Framer Motion.

## Next Steps

1. Implement the full dashboard with marketing features
2. Add backend integration
3. Implement social media platform connections
4. Add AI content generation features
5. Build analytics and reporting components

## Troubleshooting

- **Google OAuth not working**: Ensure your Client ID is correct and redirect URI matches
- **Styling issues**: Make sure Tailwind CSS is properly imported
- **Build errors**: Check TypeScript configuration and dependencies
