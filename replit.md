# replit.md

## Overview

**Where 2025 Took Me** — an interactive web experience displaying 2025 travel memories as clickable boarding passes. Features two display modes (Shuffle and Organize), polaroid photo collections, and a mobile-first bottom sheet UI. Fully static frontend app with no backend or database required.

## User Preferences

Preferred communication style: Simple, everyday language.

## System Architecture

### Frontend Architecture
- **Framework**: React 18 with TypeScript
- **Build Tool**: Vite
- **Routing**: Wouter (lightweight React router)
- **State Management**: TanStack React Query, React useState/useEffect
- **Styling**: Tailwind CSS with custom theme (CSS variables)
- **UI Components**: Minimal shadcn/ui subset (button, select, toast, tooltip, card)
- **Animations**: Framer Motion
- **Data**: All memory data defined in `client/src/lib/memories.ts`, no database

### Project Structure
```
├── client/
│   ├── public/
│   │   ├── assets/          # Photos, videos, boarding pass images (80 files)
│   │   └── favicon.png
│   ├── src/
│   │   ├── components/
│   │   │   ├── BoardingPassCard.tsx
│   │   │   ├── MemoryModal.tsx
│   │   │   └── ui/           # 6 shadcn components
│   │   ├── hooks/
│   │   │   ├── use-mobile.tsx
│   │   │   └── use-toast.ts
│   │   ├── lib/
│   │   │   ├── memories.ts   # All trip data and photo references
│   │   │   ├── queryClient.ts
│   │   │   └── utils.ts
│   │   ├── pages/
│   │   │   ├── BoardingExperience.tsx
│   │   │   └── not-found.tsx
│   │   ├── App.tsx
│   │   ├── index.css
│   │   └── main.tsx
│   └── index.html
├── server/               # Minimal Replit dev server (not needed for export)
├── export-ready/         # Clean config files for Vercel/Netlify deployment
├── EXPORT_GUIDE.md       # Step-by-step deployment instructions
├── postcss.config.js
├── tailwind.config.ts
├── tsconfig.json
└── vite.config.ts
```

### Key Design Decisions
1. **Pure Frontend**: No backend, database, or API — all data is static in memories.ts
2. **Public Assets**: All images/videos served from client/public/assets/ as static files
3. **Export-Ready**: Clean config files in export-ready/ folder for deploying outside Replit

## External Dependencies

### Frontend Libraries
- **@tanstack/react-query**: State management
- **framer-motion**: Animations
- **Radix UI**: select, toast, tooltip components
- **lucide-react**: Icons
- **Tailwind CSS**: Styling
- **wouter**: Routing

### Fonts (loaded via CSS @import)
- DM Sans, Caveat, Inter, JetBrains Mono

### Environment Variables
None required.
