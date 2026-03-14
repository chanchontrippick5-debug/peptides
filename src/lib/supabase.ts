import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

// Mock data for when Supabase is not configured
export const mockProducts: Product[] = [
  { id: '1', name: 'BPC-157 5mg', description: 'Research peptide for tissue repair and regeneration studies.', price: 1000.00, image_url: 'https://uivzoyfwtyqctsbrenfb.supabase.co/storage/v1/object/public/showcase/bpc-157.jpg', category: 'Peptides', created_at: new Date().toISOString(), updated_at: new Date().toISOString() },
  { id: '2', name: 'GHK-Cu 50mg', description: 'Copper peptide for collagen synthesis research.', price: 1100.00, image_url: 'https://uivzoyfwtyqctsbrenfb.supabase.co/storage/v1/object/public/showcase/ghk-cu.jpg', category: 'Peptides', created_at: new Date().toISOString(), updated_at: new Date().toISOString() },
  { id: '3', name: 'Testosterone Enanthate 300mg/ml', description: 'Long-acting testosterone for research purposes.', price: 1200.00, image_url: null, category: 'Injectables', created_at: new Date().toISOString(), updated_at: new Date().toISOString() },
]

// Create a mock supabase client that uses local data
const createMockClient = () => {
  return {
    from: (_table: string) => ({
      select: (_columns: string) => ({
        limit: (n: number) => ({
          order: () => Promise.resolve({ data: mockProducts.slice(0, n), error: null })
        }),
        order: () => Promise.resolve({ data: mockProducts, error: null }),
        eq: () => ({
          order: () => Promise.resolve({ data: mockProducts, error: null })
        })
      })
    })
  } as any
}

// Use real client if credentials exist, otherwise mock
export const supabase = (supabaseUrl && supabaseAnonKey && supabaseUrl.startsWith('http'))
  ? createClient(supabaseUrl, supabaseAnonKey)
  : createMockClient()

export const isMockMode = !(supabaseUrl && supabaseAnonKey && supabaseUrl.startsWith('http'))

// Types for our database tables (matching your Supabase schema)
export type Product = {
  id: string
  name: string
  description: string
  price: number
  image_url: string | null
  category: string
  created_at: string
  updated_at: string
  Research_Applications?: string
  Preparation?: string
  Storagete?: string
  "dose range"?: string
  Frequency?: string
  "Cycle Length"?: string
  "how it works"?: string
  showcase_url?: string | null
}

export type Category = {
  id: string
  name: string
  icon: string
  product_count: number
}
