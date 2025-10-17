# Chakshi Backend - Complete Implementation Setup Script

Write-Host "`n╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        CHAKSHI BACKEND - COMPLETE SETUP & MIGRATION           ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

$ErrorActionPreference = "Stop"

try {
    # Navigate to backend directory
    Set-Location -Path "backend"
    
    Write-Host "📦 Step 1: Installing missing dependencies..." -ForegroundColor Yellow
    npm install --save nodemailer @types/nodemailer
    npm install --save twilio
    npm install --save socket.io
    npm install --save @types/socket.io
    npm install --save pdfkit
    npm install --save @types/pdfkit
    npm install --save exceljs
    npm install --save date-fns
    
    Write-Host "✅ Dependencies installed`n" -ForegroundColor Green
    
    Write-Host "🗄️  Step 2: Generating Prisma Client..." -ForegroundColor Yellow
    npx prisma generate
    Write-Host "✅ Prisma client generated`n" -ForegroundColor Green
    
    Write-Host "🔄 Step 3: Creating database migration..." -ForegroundColor Yellow
    npx prisma migrate dev --name add_complete_features --create-only
    Write-Host "✅ Migration created`n" -ForegroundColor Green
    
    Write-Host "`n" -ForegroundColor Green
    Write-Host "⚠️  IMPORTANT NEXT STEPS:" -ForegroundColor Yellow
    Write-Host "1. Review the migration file in prisma/migrations/" -ForegroundColor White
    Write-Host "2. Run: npx prisma migrate deploy (to apply migration)" -ForegroundColor White
    Write-Host "3. Set up environment variables for:" -ForegroundColor White
    Write-Host "   - Email service (SMTP or SendGrid)" -ForegroundColor Cyan
    Write-Host "   - SMS service (Twilio)" -ForegroundColor Cyan
    Write-Host "   - Video service (Zoom/Google Meet)" -ForegroundColor Cyan
    Write-Host "`n4. Restart the backend server" -ForegroundColor White
    Write-Host "`n📖 Check BACKEND_TODO.md for detailed implementation guide`n" -ForegroundColor Green
    
} catch {
    Write-Host "`n❌ ERROR: $_" -ForegroundColor Red
    Write-Host "Please fix the error and run again`n" -ForegroundColor Yellow
} finally {
    Set-Location -Path ".."
}
