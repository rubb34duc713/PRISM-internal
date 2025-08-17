# 🚀 PRISM Local Development Setup for Mac

## Prerequisites
- **macOS** (Intel or Apple Silicon)
- **Node.js 18+** (Download from [nodejs.org](https://nodejs.org/))
- **Git** (Download from [git-scm.com](https://git-scm.com/))
- **Homebrew** (Will be installed automatically)
- **yt-dlp** (Will be installed automatically)

## Automated Setup (5 minutes)

### 1. Clone the Repository
```bash
git clone https://github.com/rubb34duc713/wow-ai-tool.git
cd wow-ai-tool
```

### 2. Run the Setup Script
```bash
chmod +x setup-colleague.sh
./setup-colleague.sh
```

The script will automatically:
- ✅ Check Node.js version
- ✅ Install Homebrew (if needed)
- ✅ Install yt-dlp for YouTube processing
- ✅ Install npm dependencies
- ✅ Set up environment variables
- ✅ Create test scripts

### 3. Start Development Server
```bash
npm run dev
```

### 4. Open in Browser
Visit: http://localhost:5173

### 5. Test YouTube Functionality (Optional)
```bash
./test-youtube.sh
```

## 🎯 What You'll Have Access To

### ✅ Full Functionality
- **AI Chat**: Multiple LLM providers (OpenAI, Claude, Grok, Gemini)
- **Twitter Integration**: Real-time tweet fetching and analysis
- **YouTube Processing**: Video transcription and analysis
- **Crypto Data**: CoinGecko market data integration
- **Search**: Google Custom Search integration
- **Database**: Full Supabase database access

### 🔧 Available Features
- **Chat Interface**: Conversational AI with multiple personas
- **Twitter Dashboard**: Tweet monitoring and sentiment analysis
- **Video Library**: YouTube video processing and summaries
- **Daily Briefings**: Automated market analysis reports
- **RSS Integration**: News feed processing
- **Smart Search**: Multi-source intelligent search

## 🛠 Development Commands

```bash
# Start development server
npm run dev

# Build for production
npm run build

# Run type checking
npm run check

# Format code
npm run format

# Lint code
npm run lint
```

## 📊 Database Access

The app connects to a shared Supabase database with:
- Real market data and analysis
- Twitter posts and sentiment analysis
- Video transcriptions and summaries
- Chat conversations and interactions

## 🔑 API Keys Included

The `.env.colleague` file includes working keys for:
- OpenAI GPT models
- Anthropic Claude
- X.AI Grok
- Google AI (Gemini)
- Twitter API
- CoinGecko Pro
- Google Search
- Supabase database

## 📞 Support

If you encounter any issues:

### General Setup Issues
1. Check that Node.js 18+ is installed: `node --version`
2. Ensure all dependencies installed: `npm install`
3. Verify the `.env` file is in the project root
4. Check the development server is running on port 5173

### YouTube Processing Issues
5. Verify yt-dlp is installed: `which yt-dlp`
6. Update yt-dlp: `brew upgrade yt-dlp`
7. Check Chrome is installed (needed for cookies): `/Applications/Google Chrome.app`
8. Test yt-dlp manually: `yt-dlp --version`

### Common YouTube Errors
- **"Video unavailable"**: YouTube bot detection is blocking the request
- **"No working yt-dlp installation found"**: Run `brew install yt-dlp`
- **"Command failed"**: Try updating yt-dlp with `brew upgrade yt-dlp`
- **"Duration unknown"**: This is expected due to bot detection, transcription will still work

## 🚨 Important Notes

- Keep the `.env` file secure and don't commit it to git
- The database is shared, so your changes may affect others
- API keys have usage limits, please use responsibly
- This is a development environment with real data and costs

## 🎉 You're Ready!

Once running, you'll have access to the full PRISM AI Intelligence Platform locally with all features enabled.