# 🚀 QUICK START - 5 SIMPLE COMMANDS

## For Complete Beginners - Copy & Paste These Commands

### STEP 1: Get Supabase Database URL
1. Go to: https://supabase.com
2. Sign up (free)
3. Create new project: "chakshi-db"
4. Wait 2-3 minutes
5. Go to: Settings → Database → Connection String
6. Copy the URL

### STEP 2: Create .env File
1. Go to `backend` folder
2. Copy `.env.template` and rename to `.env`
3. Paste your Supabase URL and keys
4. Save the file

### STEP 3: Run These Commands (One by One)

```powershell
# Command 1: Go to backend folder
cd backend

# Command 2: Install packages (if not done)
npm install

# Command 3: Create database tables
npx prisma migrate dev --name initial_setup

# Command 4: Start backend server
npm run dev
```

**Keep this terminal open!** You should see: ✅ "Server running on http://0.0.0.0:5000"

### STEP 4: Start Frontend (New Terminal)

Open a NEW terminal and run:

```powershell
# Command 1: Go to frontend folder
cd frontend

# Command 2: Install packages (if not done)
npm install

# Command 3: Start frontend
npm start
```

**Browser should open automatically** to http://localhost:3000

### STEP 5: Test It!
1. Open: http://localhost:3000
2. You should see the Chakshi login page
3. Try creating an account

---

## ✅ Success Looks Like This:

**Terminal 1 (Backend):**
```
✅ Database connection established
🚀 Chakshi Backend server running on http://0.0.0.0:5000
📚 API Documentation available at http://0.0.0.0:5000/api/docs
```

**Terminal 2 (Frontend):**
```
webpack compiled successfully
Compiled successfully!
Local: http://localhost:3000
```

**Browser:**
- Chakshi app loads
- No error messages
- Can see login/signup form

---

## ❌ Common Errors & Fixes

### Error: "Environment variable not found: DATABASE_URL"
**Fix:** Create `.env` file in backend folder with DATABASE_URL

### Error: "Port 5000 already in use"
**Fix:** 
```powershell
netstat -ano | findstr :5000
taskkill /PID [number_shown] /F
```

### Error: "npm: command not found"
**Fix:** Install Node.js from https://nodejs.org

### Error: "Cannot find module..."
**Fix:** 
```powershell
npm install
```

---

## 🆘 STILL STUCK?

Share with me:
1. Which step you're on
2. Copy-paste the error message
3. Screenshot if possible

I'll help you fix it! 😊

---

## 📁 File Structure (Where Things Are)

```
chakshi-fr-be-didi/
├── backend/                    ← Your backend code
│   ├── .env                   ← CREATE THIS (your secrets)
│   ├── .env.template          ← Template to copy
│   ├── src/                   ← Backend source code
│   ├── prisma/                ← Database schema
│   └── package.json           ← Backend dependencies
│
├── frontend/                   ← Your React app
│   ├── src/                   ← React components
│   ├── public/                ← Static files
│   └── package.json           ← Frontend dependencies
│
└── docs/                       ← Documentation
```

---

## 🎯 What to Do After Setup Works

Once both servers are running:

1. **Test existing features:**
   - Login/Signup
   - Dashboard
   - Cases (create a test case)
   - Clients (create a test client)

2. **Tell me what you need:**
   - Which features are most important?
   - What's not working that you need?
   - I'll help implement those first!

---

## 💡 Keep These Terminals Open

**Terminal 1:** Backend (must stay running)
**Terminal 2:** Frontend (must stay running)

To stop them: Press `Ctrl + C`

To restart:
- Backend: `npm run dev` (in backend folder)
- Frontend: `npm start` (in frontend folder)

---

**Ready? Start with STEP 1! 🚀**
