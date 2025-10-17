# 🚀 CHAKSHI - Quick Start (For Complete Beginners)

## ⚡ FASTEST WAY TO START (Just 2 Steps!)

### Step 1: Setup Environment
1. Open `backend` folder
2. Copy `.env.template` → rename to `.env`
3. Add your Supabase database URL (get from https://supabase.com)

### Step 2: Run The App
**Double-click:** `COMPLETE-START.bat`

That's it! Wait 60 seconds, browser will open automatically.

---

## 🔧 Manual Start (If batch file doesn't work)

### Terminal 1 - Backend:
```bash
cd backend
npm install
npm run dev
```

### Terminal 2 - Frontend:
```bash
cd frontend  
npm install
npm start
```

---

## ❌ TROUBLESHOOTING

### Problem: Blank White Screen

**Solution 1:** Wait 60 seconds (React is compiling)

**Solution 2:** Hard Refresh
- Press: `Ctrl + Shift + R`
- Or: `Ctrl + F5`

**Solution 3:** Clear Cache
1. Press `F12`
2. Right-click refresh button
3. Click "Empty Cache and Hard Reload"

**Solution 4:** Check Console
1. Press `F12`
2. Go to Console tab
3. Copy any RED errors and send to developer

### Problem: Port Already in Use

```bash
# Kill all Node processes
taskkill /F /IM node.exe

# Then run COMPLETE-START.bat again
```

### Problem: Module Not Found

```bash
cd frontend
rm -rf node_modules
npm install
```

---

## ✅ SUCCESS INDICATORS

### Backend (Terminal 1):
```
✅ Database connection established
🚀 Server running on http://0.0.0.0:5000
```

### Frontend (Terminal 2):
```
Compiled successfully!
webpack compiled with 0 warnings
Local: http://localhost:3000
```

### Browser:
- Should see Chakshi homepage
- Purple/Blue gradient background
- "Legal Case Management" text visible

---

## 📱 Access Points

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:5000
- **API Docs:** http://localhost:5000/api/docs
- **Health Check:** http://localhost:5000/health

---

## 🆘 Still Not Working?

Share these details:
1. **Which step failed?**
2. **Error message** (screenshot or copy-paste)
3. **Console errors** (Press F12 → Console tab)
4. **Terminal output** (from both windows)

---

## 📚 Project Structure

```
chakshi-fr-be-didi/
├── COMPLETE-START.bat          ← Double-click to start everything
├── backend/                    ← Node.js API
│   ├── .env                   ← ADD YOUR DATABASE URL HERE
│   ├── .env.template          ← Template to copy
│   └── src/                   ← Backend code
├── frontend/                   ← React app
│   ├── src/                   ← React components  
│   └── public/                ← Static files
└── docs/                       ← Documentation
```

---

## 🎯 Next Steps After Setup

1. **Test Login:** Create a test account
2. **Explore Features:** Dashboard, Cases, Clients
3. **Check API Docs:** http://localhost:5000/api/docs
4. **Report Issues:** Any bugs or missing features

---

**Made with ❤️ for Legal Professionals**
