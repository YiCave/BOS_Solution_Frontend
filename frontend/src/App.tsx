import React from 'react'
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom'
import { SignedIn, SignedOut, useAuth } from '@clerk/clerk-react'
import LoginPage from './pages/LoginPage'
import Dashboard from './pages/Dashboard'

// Loading component
const LoadingSpinner = () => (
  <div className="min-h-screen flex items-center justify-center bg-amber-50">
    <div className="animate-spin rounded-full h-32 w-32 border-b-2 border-blue-600"></div>
  </div>
)

// Main App component
function App() {
  return (
    <Router>
      <AppRoutes />
    </Router>
  )
}

// Routes component with Clerk integration
function AppRoutes() {
  const { isLoaded, isSignedIn } = useAuth()

  // Show loading while Clerk is initializing
  if (!isLoaded) {
    return <LoadingSpinner />
  }

  return (
    <Routes>
      {/* Login route - only show when NOT signed in */}
      <Route path="/login" element={
        isSignedIn ? <Navigate to="/dashboard" replace /> : <LoginPage />
      } />
      
      {/* Dashboard route - only show when signed in */}
      <Route path="/dashboard" element={
        isSignedIn ? <Dashboard /> : <Navigate to="/login" replace />
      } />
      
      {/* Root route - redirect based on auth state */}
      <Route path="/" element={
        isSignedIn ? <Navigate to="/dashboard" replace /> : <Navigate to="/login" replace />
      } />
      
      {/* Catch all - redirect to appropriate route */}
      <Route path="*" element={
        isSignedIn ? <Navigate to="/dashboard" replace /> : <Navigate to="/login" replace />
      } />
    </Routes>
  )
}

export default App
