import { create } from 'zustand'
import type { User } from '@/types'
import { ENABLE_DEV_BYPASS } from '@/constants'

interface AuthState {
  user: User | null
  token: string | null
  setAuth: (user: User, token: string) => void
  clearAuth: () => void
  isAuthenticated: () => boolean
  bypassDevLogin: () => void
}

/**
 * Authentication store using Zustand
 * Manages user authentication state
 */
export const useAuthStore = create<AuthState>((set, get) => ({
  user: null,
  token: typeof window !== 'undefined' ? localStorage.getItem('auth_token') : null,

  setAuth: (user: User, token: string) => {
    if (typeof window !== 'undefined') {
      localStorage.setItem('auth_token', token)
    }
    set({ user, token })
  },

  clearAuth: () => {
    if (typeof window !== 'undefined') {
      localStorage.removeItem('auth_token')
    }
    set({ user: null, token: null })
  },

  isAuthenticated: () => {
    return !!get().user && !!get().token
  },

  /**
   * Dev bypass: Creates a mock authenticated user for development
   * Only works when ENABLE_DEV_BYPASS is true (development mode only)
   */
  bypassDevLogin: () => {
    if (!ENABLE_DEV_BYPASS) {
      console.warn('Dev bypass is only available in development mode')
      return
    }

    const devUser: User = {
      id: 'dev-user-1',
      email: 'dev@hobbyhive.local',
      name: 'Dev User',
      avatar: undefined,
      city: 'San Francisco',
      bio: 'Development user - bypassed authentication',
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
    }

    const devToken = 'dev-bypass-token-' + Date.now()

    get().setAuth(devUser, devToken)
    
    // Redirect to dashboard after bypass
    if (typeof window !== 'undefined') {
      window.location.href = '/dashboard'
    }
  },
}))

