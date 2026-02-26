# Export Guide: Where 2025 Took Me

## Quick Export (recommended)

Run the export script from the Replit shell:

```bash
bash export.sh
```

This creates a `where-2025-took-me-export/` folder with everything ready to deploy. Then:

```bash
cd where-2025-took-me-export
npm install
npm run build
```

Push that folder to GitHub and deploy on Vercel or Netlify.

---

## Manual Export

### Step 1: Copy these files to a new folder

```
your-project/
├── client/
│   ├── public/
│   │   ├── assets/          (all photos, videos, boarding pass images - 80 files)
│   │   └── favicon.png
│   ├── src/
│   │   ├── components/
│   │   │   ├── BoardingPassCard.tsx
│   │   │   ├── MemoryModal.tsx
│   │   │   └── ui/
│   │   │       ├── button.tsx
│   │   │       ├── card.tsx
│   │   │       ├── select.tsx
│   │   │       ├── toast.tsx
│   │   │       ├── toaster.tsx
│   │   │       └── tooltip.tsx
│   │   ├── hooks/
│   │   │   ├── use-mobile.tsx
│   │   │   └── use-toast.ts
│   │   ├── lib/
│   │   │   ├── memories.ts
│   │   │   ├── queryClient.ts
│   │   │   └── utils.ts
│   │   ├── pages/
│   │   │   ├── BoardingExperience.tsx
│   │   │   └── not-found.tsx
│   │   ├── App.tsx
│   │   ├── index.css
│   │   └── main.tsx
│   └── index.html
├── postcss.config.js
├── tailwind.config.ts
├── tsconfig.json
├── vite.config.ts
└── package.json
```

### Step 2: Use the export-ready config files

Replace the root config files with the clean versions from `export-ready/`:

| Source | Destination |
|--------|-------------|
| `export-ready/package.json` | `package.json` |
| `export-ready/vite.config.ts` | `vite.config.ts` |
| `export-ready/tsconfig.json` | `tsconfig.json` |
| `export-ready/tailwind.config.ts` | `tailwind.config.ts` |

These remove all Replit-specific plugins, server dependencies, and database code.

### Step 3: Install and build

```bash
npm install
npm run build
```

The built files will be in the `dist/` folder.

### Step 4: Deploy

**Vercel:**
- Push to GitHub, then import in Vercel
- Build command: `npm run build`
- Output directory: `dist`
- Framework preset: Vite

**Netlify:**
- Push to GitHub, then import in Netlify
- Build command: `npm run build`
- Publish directory: `dist`

### Files to DELETE before exporting

These are Replit-specific or no longer needed:

- `.replit` - Replit workspace config
- `replit.md` - Replit project notes
- `.cache/` - Replit cache
- `.local/` - Replit local state
- `.upm/` - Replit package manager state
- `server/` - Minimal dev server (only needed inside Replit)
- `export-ready/` - Config templates (after you've copied them)
- `EXPORT_GUIDE.md` - This file
- `node_modules/` - Will be recreated by `npm install`
- `dist/` - Will be recreated by `npm run build`
- `package-lock.json` - Will be recreated by `npm install`

### Environment Variables

**None required.** This is a fully static frontend app with no backend or database.

### What was removed during cleanup

| Removed | Reason |
|---------|--------|
| Express server + routes | App is pure frontend, no API calls |
| PostgreSQL / Drizzle ORM | App uses localStorage only |
| 38 unused UI components | Only 6 are actually used |
| 67 unused image assets | Leftovers from earlier iterations |
| 25+ Google Fonts | Only 4 fonts are actually used |
| Passport / auth code | Not used |
| Server-side dependencies | express, pg, drizzle, passport, etc. |
| Replit Vite plugins | cartographer, dev-banner, runtime-error-modal |

### Dependencies (export-ready/package.json)

**Production (14 packages):**
- React, React DOM, Wouter (routing)
- Framer Motion (animations)
- TanStack React Query (state)
- Radix UI: select, slot, toast, tooltip
- Tailwind utilities: class-variance-authority, clsx, tailwind-merge, tailwindcss-animate
- Lucide React (icons)

**Dev (10 packages):**
- Vite, React plugin, TypeScript
- Tailwind CSS, PostCSS, Autoprefixer
- Type definitions for React and Node

### Notes

- Total asset size is ~193MB (mostly travel photos). If you hit deploy size limits, consider compressing images.
- Fonts (DM Sans, Caveat, Inter, JetBrains Mono) load via CSS @import in index.css.
- The app stores no user data and has no server requirements.
