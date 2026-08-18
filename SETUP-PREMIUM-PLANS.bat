@echo off
echo ========================================
echo  Premium Plans Setup Script
echo ========================================
echo.

echo Step 1: Generating Prisma Client...
call npx prisma generate
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to generate Prisma client
    pause
    exit /b 1
)
echo [SUCCESS] Prisma client generated
echo.

echo Step 2: Running Database Migration...
call npx prisma migrate dev --name add_premium_plan_fields
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Migration failed
    echo Make sure DATABASE_URL is configured in .env.local
    pause
    exit /b 1
)
echo [SUCCESS] Migration completed
echo.

echo Step 3: Seeding 20 Premium Plans...
call npx tsx prisma/seed-premium.ts
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Seeding failed
    pause
    exit /b 1
)
echo [SUCCESS] 20 premium plans seeded
echo.

echo ========================================
echo  Setup Complete!
echo ========================================
echo.
echo Your premium investment platform is ready with:
echo - 10 VIP Plans (VIP-1 to VIP-10)
echo - 10 SVIP Plans (SVIP-1 to SVIP-10)
echo.
echo Access at: http://localhost:3001/dashboard/plans
echo.
pause
