# Windows Setup Guide

This guide will help you run the Cognitive Assessment System on Windows.

## Prerequisites

Before running the project, ensure you have the following installed:

1. **Node.js** (v16 or higher)
   - Download from: https://nodejs.org/
   - Choose the LTS version
   - Verify installation: Open Command Prompt and run `node --version`

2. **MongoDB** (v4.4 or higher)
   - Download from: https://www.mongodb.com/try/download/community
   - Install MongoDB Community Server
   - Start MongoDB service: `mongod` (or use MongoDB Compass)

3. **Git** (optional, for cloning)
   - Download from: https://git-scm.com/download/win

## Quick Start

### Option 1: Batch Script (Recommended)
1. Double-click `run-project.bat`
2. The script will automatically:
   - Check prerequisites
   - Install dependencies
   - Seed the database
   - Start both servers
   - Open the application in your browser

### Option 2: PowerShell Script
1. Right-click on `run-project.ps1`
2. Select "Run with PowerShell"
3. If prompted about execution policy, run:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

### Option 3: Manual Setup
1. Open Command Prompt as Administrator
2. Navigate to the project directory
3. Run the following commands:

```cmd
# Install backend dependencies
cd server
npm install

# Install frontend dependencies
cd ../frontend
npm install

# Seed the database
cd ../server
npm run seed:enhanced

# Start backend server (in one terminal)
npm run dev

# Start frontend server (in another terminal)
cd ../frontend
npm run dev
```

## Access the Application

Once the servers are running:

- **Frontend Application**: http://localhost:3000
- **Backend API**: http://localhost:3001
- **API Documentation**: http://localhost:3001/api/docs

## Login Credentials

### Admin Accounts
- **Email**: `admin@cognitiveschool.edu` | **Password**: `admin123`
- **Email**: `principal@cognitiveschool.edu` | **Password**: `admin123`

### Teacher Accounts
- **Email**: `emily.rodriguez@cognitiveschool.edu` | **Password**: `teacher123`
- **Email**: `david.thompson@cognitiveschool.edu` | **Password**: `teacher123`
- **Email**: `lisa.wang@cognitiveschool.edu` | **Password**: `teacher123`

### Student Accounts
- **Email**: `emma.davis@cognitiveschool.edu` | **Password**: `student123`
- **Email**: `alex.johnson@cognitiveschool.edu` | **Password**: `student123`
- **Email**: `sophia.martinez@cognitiveschool.edu` | **Password**: `student123`

## Troubleshooting

### Common Issues

1. **Port Already in Use**
   - The script will automatically attempt to free ports 3000 and 3001
   - If issues persist, manually kill processes using these ports

2. **MongoDB Not Running**
   - Start MongoDB service: `mongod`
   - Or use MongoDB Compass to start the service

3. **Node.js Not Found**
   - Ensure Node.js is installed and added to PATH
   - Restart Command Prompt after installation

4. **Permission Errors**
   - Run Command Prompt as Administrator
   - For PowerShell, adjust execution policy if needed

5. **Dependencies Installation Failed**
   - Clear npm cache: `npm cache clean --force`
   - Delete `node_modules` folders and reinstall

### Manual Port Management

If you need to manually free ports:

```cmd
# Find processes using port 3000
netstat -ano | findstr :3000

# Kill process by PID (replace XXXX with actual PID)
taskkill /PID XXXX /F

# Repeat for port 3001
netstat -ano | findstr :3001
taskkill /PID XXXX /F
```

### Reset Database

To reset the database with fresh data:

```cmd
cd server
npm run seed:enhanced
```

## Stopping the Application

- **Batch Script**: Press any key in the script window
- **Manual**: Close both terminal windows or press `Ctrl+C` in each
- **PowerShell**: Press any key in the PowerShell window

## File Structure

```
project/
├── run-project.bat          # Windows batch script
├── run-project.ps1          # PowerShell script
├── WINDOWS_SETUP.md         # This file
├── server/                  # Backend application
│   ├── src/
│   ├── package.json
│   └── ...
└── frontend/                # Frontend application
    ├── src/
    ├── package.json
    └── ...
```

## Support

If you encounter any issues:

1. Check the console output for error messages
2. Ensure all prerequisites are installed correctly
3. Verify MongoDB is running
4. Check that ports 3000 and 3001 are available
5. Try running the manual setup steps

## Features

The application includes:

- **Student Dashboard**: Take assessments, view progress
- **Teacher Dashboard**: Generate questions, monitor students
- **Admin Dashboard**: User management, system analytics
- **Adaptive Assessment**: AI-powered question generation
- **Progress Tracking**: Detailed analytics and reporting

Enjoy using the Cognitive Assessment System!
