# 🚀 HobbyHive Run Scripts

This directory contains scripts to easily run the HobbyHive application.

## Quick Start

### Windows (PowerShell) - Recommended
```powershell
.\run.ps1
```

### Windows (Command Prompt)
```cmd
run.bat
```

### Mac / Linux / Unix
```bash
./run.sh
```

### Using npm (Cross-platform)
```bash
npm run dev:all
```

## What These Scripts Do

All scripts run both the backend and frontend development servers simultaneously:

- **Backend**: Runs on `http://localhost:3001`
- **Frontend**: Runs on `http://localhost:3000`

The scripts use `concurrently` to run both servers in a single terminal window with colored output.

## Prerequisites

1. **Install dependencies** (first time only):
   ```bash
   npm install
   ```

2. **Set up environment variables** (see `README.md` or `STARTUP.md` for details):
   - `backend/.env` - Database and backend configuration
   - `apps/web/.env.local` - Frontend configuration (optional)

3. **Set up database** (first time only):
   ```bash
   cd backend
   npm run db:generate
   npm run db:push
   ```

## Stopping the Servers

Press `Ctrl+C` in the terminal to stop both servers.

## Alternative: Run Servers Separately

If you prefer to run servers in separate terminals:

**Terminal 1 - Backend:**
```bash
npm run dev:backend
```

**Terminal 2 - Frontend:**
```bash
npm run dev
```

## Troubleshooting

### Script not found
- Make sure you're in the `HobbyHive` directory
- Windows: You may need to allow script execution in PowerShell:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

### Port already in use
- Kill processes on ports 3000 or 3001:
  - Windows: `netstat -ano | findstr :3000` then `taskkill /PID <pid> /F`
  - Mac/Linux: `lsof -ti:3000 | xargs kill -9`

### Dependencies not installed
- Run `npm install` in the root directory

