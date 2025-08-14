import React, { useEffect, useState } from 'react'
import { motion } from 'framer-motion'
import { SignIn, useAuth } from '@clerk/clerk-react'
import LoadingSpinner from '../components/LoadingSpinner'
import { 
  BarChart3, TrendingUp, Target, Zap, 
  PieChart, LineChart, BarChart, Gauge, 
  Calendar, Clock, Settings, Globe, Mail,
  Users, Shield, Star, Award, Rocket, 
  Lightbulb, Brain, Cpu
} from 'lucide-react'

interface Component {
  id: number
  x: number
  y: number
  vx: number
  vy: number
  size: number
  icon: React.ComponentType<any>
  color: string
  opacity: string
  depth: number
  isColliding: boolean
}

const LoginPage: React.FC = () => {
  const { isLoaded } = useAuth()
  const [components, setComponents] = useState<Component[]>(() => {
    const icons = [BarChart3, TrendingUp, Target, Zap, PieChart, LineChart, BarChart, Gauge, Calendar, Clock, Settings, Globe, Mail, Users, Shield, Star, Award, Rocket, Lightbulb, Brain, Cpu]
    const colors = ['text-blue-400', 'text-green-400', 'text-purple-400', 'text-orange-400', 'text-pink-400', 'text-indigo-400', 'text-teal-400', 'text-amber-400']
    
    return Array.from({ length: 20 }, (_, i) => ({
      id: i,
      x: Math.random() * (window.innerWidth - 100) + 50, // Spread across full width
      y: Math.random() * (window.innerHeight - 100) + 50,
      vx: (Math.random() - 0.5) * 8 + 2, // Faster movement
      vy: (Math.random() - 0.5) * 8 + 2,
      size: Math.random() * 20 + 25, // Bigger components
      icon: icons[i % icons.length],
      color: colors[i % colors.length],
      opacity: `${Math.random() * 0.4 + 0.3}`, // Dynamic opacity
      depth: Math.floor(Math.random() * 3) + 1,
      isColliding: false
    }))
  })

  useEffect(() => {
    const animationFrame = () => {
      setComponents(prevComponents => 
        prevComponents.map(comp => {
          let newX = comp.x + comp.vx
          let newY = comp.y + comp.vy
          let newVx = comp.vx
          let newVy = comp.vy
          let isColliding = false

          // Screen edge collision
          if (newX <= 0 || newX >= window.innerWidth - comp.size) {
            newVx = -newVx
            newX = Math.max(0, Math.min(window.innerWidth - comp.size, newX))
          }
          if (newY <= 0 || newY >= window.innerHeight - comp.size) {
            newVy = -newVy
            newY = Math.max(0, Math.min(window.innerHeight - comp.size, newY))
          }

          // Component-to-component collision
          prevComponents.forEach(otherComp => {
            if (comp.id !== otherComp.id) {
              const distance = Math.sqrt(
                Math.pow(newX - otherComp.x, 2) + Math.pow(newY - otherComp.y, 2)
              )
              if (distance < (comp.size + otherComp.size) / 2) {
                newVx = -newVx
                newVy = -newVy
                isColliding = true
                // Move away to prevent sticking
                const angle = Math.atan2(newY - otherComp.y, newX - otherComp.x)
                newX = otherComp.x + Math.cos(angle) * (comp.size + otherComp.size) / 2
                newY = otherComp.y + Math.sin(angle) * (comp.size + otherComp.size) / 2
              }
            }
          })

          return {
            ...comp,
            x: newX,
            y: newY,
            vx: newVx,
            vy: newVy,
            isColliding
          }
        })
      )
    }

    const interval = setInterval(animationFrame, 20) // Faster movement
    return () => clearInterval(interval)
  }, [])

  // Show loading spinner while Clerk is initializing
  if (!isLoaded) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-amber-50">
        <LoadingSpinner size="xl" color="blue" />
      </div>
    )
  }

  return (
    <div className="min-h-screen relative overflow-hidden bg-amber-50">
      {/* Notebook Background Lines */}
      <div className="absolute inset-0 pointer-events-none">
        {Array.from({ length: 25 }, (_, i) => (
          <div
            key={i}
            className="absolute w-full h-0.5 bg-blue-200 opacity-60"
            style={{
              top: `${(i + 1) * 40}px`,
              left: '0',
              right: '0'
            }}
          />
        ))}
      </div>

      {/* Animated Background Components */}
      {components.map(comp => {
        const IconComponent = comp.icon
        const depthOpacity = comp.depth === 1 ? 0.3 : comp.depth === 2 ? 0.5 : 0.7
        
        return (
          <motion.div
            key={comp.id}
            className={`absolute ${comp.color}`}
            style={{
              left: `${comp.x}px`,
              top: `${comp.y}px`,
              opacity: depthOpacity,
              zIndex: comp.depth,
              filter: comp.isColliding ? 'drop-shadow(0 0 20px currentColor)' : 'none'
            }}
            animate={{
              scale: comp.isColliding ? [1, 1.2, 1] : 1,
              opacity: comp.isColliding ? [depthOpacity, depthOpacity * 1.5, depthOpacity] : depthOpacity
            }}
            transition={{
              duration: comp.isColliding ? 0.3 : 0.5,
              ease: "easeInOut"
            }}
          >
            <IconComponent size={comp.size} />
          </motion.div>
        )
      })}

      {/* Main Content */}
      <div className="relative z-10 flex flex-col items-center justify-center min-h-screen px-4">
        {/* Header Section */}
        <motion.div 
          className="text-center mb-8"
          initial={{ opacity: 0, y: -30 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.8, delay: 0.2 }}
        >
          <motion.div 
            className="w-20 h-20 bg-gradient-to-br from-blue-500 to-purple-600 rounded-2xl mx-auto mb-6 flex items-center justify-center shadow-2xl"
            whileHover={{ scale: 1.05, rotate: 5 }}
            transition={{ duration: 0.3 }}
          >
            <span className="text-white text-2xl font-bold">AI</span>
          </motion.div>
          
          <motion.h1 
            className="text-5xl font-bold text-gray-800 font-poppins mb-4 bg-gradient-to-r from-blue-600 to-purple-600 bg-clip-text text-transparent"
            initial={{ opacity: 0, y: -20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8, delay: 0.4 }}
          >
            Automate. Analyze. Accelerate.
          </motion.h1>
          
          <motion.p 
            className="text-xl text-gray-600 font-inter max-w-2xl mx-auto leading-relaxed"
            initial={{ opacity: 0, y: -20 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.8, delay: 0.6 }}
          >
            Your all-in-one marketing growth companion
          </motion.p>
        </motion.div>

        {/* Clerk SignIn Component */}
        <motion.div
          initial={{ opacity: 0, scale: 0.9, y: 30 }}
          animate={{ opacity: 1, scale: 1, y: 0 }}
          transition={{ duration: 0.8, delay: 0.8 }}
        >
          <SignIn 
            appearance={{
              elements: {
                rootBox: "w-full max-w-lg",
                card: "bg-white/95 backdrop-blur-md rounded-3xl shadow-2xl p-10 border border-gray-100/50",
                headerTitle: "text-3xl font-bold text-gray-800 font-poppins text-center mb-3",
                headerSubtitle: "text-lg text-gray-600 font-inter text-center mb-10",
                formButtonPrimary: "w-full bg-white border-2 border-gray-200 rounded-2xl py-6 px-8 font-semibold text-gray-700 font-inter text-lg hover:border-blue-300 hover:shadow-xl transition-all duration-300",
                socialButtonsBlockButton: "w-full bg-white border-2 border-gray-200 rounded-2xl py-6 px-8 flex items-center justify-center space-x-4 font-semibold text-gray-700 font-inter text-lg hover:border-blue-300 hover:shadow-xl transition-all duration-300",
                footerActionLink: "text-blue-600 hover:text-blue-700 font-medium hover:underline transition-all duration-200"
              }
            }}
          />
        </motion.div>

        {/* Footer */}
        <motion.div 
          className="text-center mt-12 text-gray-500 font-inter"
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          transition={{ duration: 0.8, delay: 1.0 }}
        >
          <p className="text-sm">Powered by AI • Built for Growth • Secure by Design</p>
        </motion.div>
      </div>
    </div>
  )
}

export default LoginPage
