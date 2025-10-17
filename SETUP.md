# 🚀 Chakshi Legal Platform - Setup Guide

## 📋 Prerequisites

- **Node.js** v18+ ([Download](https://nodejs.org/))
- **PostgreSQL** database (we use Supabase - already configured)
- **Git** ([Download](https://git-scm.com/))

## ⚡ Quick Start (5 Minutes)

### Step 1: Install Dependencies

```powershell
# Install root dependencies
npm install

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
cd ..
```

### Step 2: Setup Backend Database

```powershell
cd backend
npx prisma generate
npx prisma migrate deploy
cd ..
```

### Step 3: Start the Application

**Option A: Double-click the launcher**
- Simply double-click `START.bat` in the root folder

**Option B: Manual start**
```powershell
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend
cd frontend
npm start
```

## 🌐 Access the Application

Once started, open your browser:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **API Documentation**: http://localhost:5000/api/docs
- **Health Check**: http://localhost:5000/health

## 👥 Demo Login Credentials

### Advocate Account
- Email: `advocate@demo.com`
- Password: `password123`

### Student Account
- Email: `student@demo.com`
- Password: `password123`

### Clerk Account
- Email: `clerk@demo.com`
- Password: `password123`

### Admin Account
- Email: `admin@demo.com`
- Password: `password123`

## 📁 Project Structure

```
chakshi-fr-be-didi/
├── backend/              # Node.js + TypeScript API
│   ├── prisma/          # Database schema & migrations
│   ├── src/             # Source code
│   │   ├── modules/     # Feature modules
│   │   ├── middleware/  # Express middleware
│   │   └── config/      # Configuration
│   └── .env             # Environment variables
├── frontend/            # React frontend
│   ├── src/
│   │   ├── components/  # Shared components
│   │   ├── contexts/    # React contexts
│   │   ├── AdvocatePages/ # Advocate dashboard
│   │   ├── StudentPages/  # Student dashboard
│   │   ├── ClerkComponents/ # Clerk interface
│   │   └── Admin/       # Admin panel
│   └── public/
└── START.bat            # Quick launcher
```

## 🔧 Configuration

### Backend Environment Variables

The backend is already configured with Supabase. Check `backend/.env`:

```env
DATABASE_URL=postgresql://...
SUPABASE_URL=https://rfdzaiegjlobxwxdjrpk.supabase.co
SUPABASE_ANON_KEY=eyJhbGc...
PORT=5000
JWT_SECRET=change-this-to-a-random-secret-key-at-least-32-characters-long
CORS_ORIGIN=http://localhost:3000
```

### Frontend Configuration

The frontend automatically connects to `http://localhost:5000` via proxy.

## 🛠️ Development Commands

### Backend Commands

```powershell
cd backend

# Development server with auto-reload
npm run dev

# Build for production
npm run build

# Start production server
npm start

# Database operations
npm run migrate         # Create new migration
npm run db:generate     # Generate Prisma client
npm run db:studio       # Open Prisma Studio GUI

# Code quality
npm run lint           # Check code
npm run format         # Format code
npm test              # Run tests
```

### Frontend Commands

```powershell
cd frontend

# Development server
npm start

# Build for production
npm run build

# Run tests
npm test
```

## 🐛 Troubleshooting

### Port Already in Use

If you see "Port already in use" errors:

```powershell
# Kill all Node processes
taskkill /F /IM node.exe

# Or kill specific port (replace 3000/5000)
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

### Database Connection Issues

```powershell
cd backend
npx prisma generate
npx prisma migrate deploy
```

### Frontend Won't Start

```powershell
cd frontend
rm -rf node_modules package-lock.json
npm install
npm start
```

### Clear Cache

```powershell
# Backend
cd backend
rm -rf node_modules package-lock.json
npm install

# Frontend
cd frontend
rm -rf node_modules package-lock.json
npm install
```

## 📚 Features Overview

### For Advocates
- **Dashboard**: Case analytics and insights
- **Case Management**: Track and manage cases
- **Client Portal**: Client management system
- **Document Management**: Upload and organize documents
- **Legal Research**: AI-powered research tools
- **Contract Analysis**: Compare and analyze contracts

### For Students
- **Learning Dashboard**: Track progress
- **Courses**: Access legal courses
- **Moot Court**: Practice courtroom skills
- **Library**: Access legal resources
- **Career Center**: Job opportunities
- **Exam Preparation**: Test preparation tools

### For Clerks
- **Case Tracking**: Monitor case progress
- **SMS Logs**: Communication history
- **Fake Case Checker**: Verify case authenticity
- **Quick Actions**: Common tasks shortcuts

### For Admins
- **User Management**: Manage all users
- **System Settings**: Platform configuration
- **Analytics**: Platform usage statistics

## 🔐 Security Notes

⚠️ **Important for Production:**

1. Change `JWT_SECRET` in `backend/.env` to a secure random string
2. Update CORS_ORIGIN to your production domain
3. Use environment-specific `.env` files
4. Never commit `.env` files to Git

## 📝 API Documentation

Once the backend is running, visit:
- Swagger UI: http://localhost:5000/api/docs

## 🚀 Deployment

### Backend Deployment (Render/Railway)

1. Connect your GitHub repository
2. Set environment variables from `backend/.env`
3. Build command: `cd backend && npm install && npx prisma generate && npm run build`
4. Start command: `cd backend && npm start`

### Frontend Deployment (Vercel/Netlify)

1. Connect your GitHub repository
2. Build command: `cd frontend && npm run build`
3. Publish directory: `frontend/build`
4. Set environment variable: `REACT_APP_API_URL=your-backend-url`

## 📞 Support

For issues or questions:
- Check existing issues in the repository
- Create a new issue with detailed information
- Include error messages and screenshots

## 📄 License

MIT License - See LICENSE file for details

---

**Happy Coding! 🎉**
