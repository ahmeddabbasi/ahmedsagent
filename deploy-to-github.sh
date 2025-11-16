#!/bin/bash

# 🚀 Frontend Deployment Script
# Prepares and pushes frontend to new GitHub repo

set -e  # Exit on error

echo "🎯 Sales Agent Frontend - GitHub Deployment"
echo "============================================"
echo ""

# Get GitHub username
read -p "Enter your GitHub username: " GITHUB_USERNAME

# Get repository name
read -p "Enter repository name (default: sales-agent-frontend): " REPO_NAME
REPO_NAME=${REPO_NAME:-sales-agent-frontend}

# Confirm
echo ""
echo "📋 Summary:"
echo "  GitHub URL: https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
echo ""
read -p "Continue? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "❌ Aborted"
    exit 1
fi

# Navigate to frontend directory
FRONTEND_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$FRONTEND_DIR"

echo ""
echo "🧹 Step 1: Cleaning up..."

# Remove old git history if exists
if [ -d ".git" ]; then
    echo "  Removing existing .git directory..."
    rm -rf .git
fi

# Remove unnecessary files
echo "  Removing development files..."
rm -f .env
rm -f server.py
rm -f start_server.sh
rm -f frontend_server.log

echo ""
echo "📝 Step 2: Preparing files..."

# Replace README with new one
if [ -f "README_NEW.md" ]; then
    mv README_NEW.md README.md
    echo "  ✅ Updated README.md"
fi

# Update .gitignore
cat > .gitignore << 'EOF'
# Logs
*.log
frontend_server.log

# Python cache
__pycache__/
*.py[cod]
*$py.class

# Virtual environments
venv/
env/

# Vercel
.vercel/

# Environment variables
.env
.env.local
.env.production
.env.development

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS files
.DS_Store
Thumbs.db

# Development files
server.py
start_server.sh

# Git
.git/
EOF
echo "  ✅ Updated .gitignore"

echo ""
echo "🔧 Step 3: Initializing Git repository..."

# Initialize new git repo
git init
git branch -M main

echo ""
echo "📦 Step 4: Committing files..."

# Add all files
git add .

# Commit
git commit -m "Initial commit: AI Sales Agent Frontend

- Real-time voice conversation interface
- WebSocket-based communication
- Silero VAD integration
- Tailwind CSS responsive design
- Production-ready for Vercel deployment"

echo ""
echo "🔗 Step 5: Adding remote repository..."

# Add remote
REPO_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
git remote add origin "$REPO_URL"

echo ""
echo "📤 Step 6: Pushing to GitHub..."
echo ""
echo "⚠️  IMPORTANT:"
echo "  1. Create the repository on GitHub first:"
echo "     https://github.com/new"
echo "  2. Repository name: $REPO_NAME"
echo "  3. Visibility: Private (recommended)"
echo "  4. Do NOT initialize with README"
echo ""
read -p "Repository created on GitHub? (y/n): " REPO_CREATED

if [ "$REPO_CREATED" != "y" ]; then
    echo ""
    echo "⏸️  Paused. Create the repository then run:"
    echo "  git push -u origin main"
    exit 0
fi

# Push to GitHub
echo ""
echo "Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ SUCCESS! Frontend pushed to GitHub"
echo ""
echo "🎯 Next Steps:"
echo ""
echo "1️⃣  Deploy to Vercel:"
echo "   • Go to: https://vercel.com/new"
echo "   • Import: $GITHUB_USERNAME/$REPO_NAME"
echo "   • Framework: Other"
echo "   • Build Command: (leave empty)"
echo "   • Output Directory: ./"
echo "   • Click Deploy"
echo ""
echo "2️⃣  Test deployment:"
echo "   • Vercel will give you a URL (e.g., https://$REPO_NAME.vercel.app)"
echo "   • Open URL and test the call"
echo ""
echo "3️⃣  Configure backend (if not already done):"
echo "   • Start backend: cd ../backend && uvicorn main:app --host 0.0.0.0 --port 8000"
echo "   • Start tunnel: cloudflared tunnel run sales-agent"
echo ""
echo "📖 Full deployment guide: ../DEPLOYMENT_GUIDE.md"
echo ""
echo "🎉 Your AI Sales Agent frontend is ready for production!"
echo ""
