#!/bin/bash

# PRISM Local Development Setup Script for Mac
# Run this after cloning the repository

echo "🚀 Setting up PRISM Local Development Environment on Mac..."
echo ""

# Check if on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "⚠️ This script is optimized for macOS. You may need to install dependencies manually."
fi

# Check Node.js version
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 18+ from https://nodejs.org/"
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js version $NODE_VERSION detected. Please update to Node.js 18+."
    exit 1
fi

echo "✅ Node.js $(node -v) detected"

# Check/Install Homebrew (required for yt-dlp)
if ! command -v brew &> /dev/null; then
    echo "📦 Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for M1/M2 Macs
    if [[ -f "/opt/homebrew/bin/brew" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zshrc
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    echo "✅ Homebrew detected"
fi

# Install yt-dlp (required for YouTube video processing)
if ! command -v yt-dlp &> /dev/null; then
    echo "📺 Installing yt-dlp for YouTube processing..."
    brew install yt-dlp
    if [ $? -eq 0 ]; then
        echo "✅ yt-dlp installed successfully"
    else
        echo "❌ Failed to install yt-dlp"
        exit 1
    fi
else
    echo "✅ yt-dlp already installed"
fi

# Update yt-dlp to latest version
echo "🔄 Updating yt-dlp to latest version..."
brew upgrade yt-dlp || brew install yt-dlp

# Check if .env.colleague exists
if [ ! -f ".env.colleague" ]; then
    echo "❌ .env.colleague file not found. Please make sure you have this file in the project root."
    exit 1
fi

# Copy environment variables
echo "📋 Setting up environment variables..."
cp .env.colleague .env
echo "✅ Environment variables configured"

# Install dependencies
echo "📦 Installing dependencies..."
npm install

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

# Test yt-dlp installation
echo "🧪 Testing yt-dlp installation..."
YT_DLP_PATH=$(which yt-dlp)
if [ -n "$YT_DLP_PATH" ]; then
    echo "✅ yt-dlp found at: $YT_DLP_PATH"
    YT_DLP_VERSION=$(yt-dlp --version 2>/dev/null)
    echo "✅ yt-dlp version: $YT_DLP_VERSION"
else
    echo "❌ yt-dlp not found in PATH"
    exit 1
fi

# Create a test script to verify YouTube functionality
echo "📝 Creating YouTube test script..."
cat > test-youtube.sh << 'SCRIPT_EOF'
#!/bin/bash
echo "🧪 Testing YouTube processing..."
curl -X POST http://localhost:5173/api/ingest \
  -H "Content-Type: application/json" \
  -d '{"source": "youtube", "url": "https://www.youtube.com/watch?v=dQw5w9WgXcQ"}' \
  --max-time 30
echo ""
echo "✅ Test complete. Check the response above."
SCRIPT_EOF
chmod +x test-youtube.sh

# Check if everything is ready
echo ""
echo "🎉 Setup complete! You can now start the development server:"
echo ""
echo "   npm run dev"
echo ""
echo "Then open your browser to: http://localhost:5173"
echo ""
echo "🧪 To test YouTube functionality (after starting dev server):"
echo "   ./test-youtube.sh"
echo ""
echo "📚 Need help? Check COLLEAGUE_SETUP.md for detailed instructions."
echo ""
echo "🔧 Dependencies installed:"
echo "   ✅ Node.js $(node -v)"
echo "   ✅ yt-dlp $YT_DLP_VERSION"
echo "   ✅ Homebrew $(brew --version | head -1)"