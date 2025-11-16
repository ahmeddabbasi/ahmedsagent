# 🎙️ AI Sales Agent - Frontend

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone)

Real-time AI voice conversation interface for sales automation. Built with Vanilla JavaScript and deployed on Vercel.

---

## 🚀 Features

- 🎤 **Real-time Voice Conversation** - Natural speech interaction with AI
- 🔊 **Voice Activity Detection (VAD)** - Smart audio processing with Silero VAD
- ⚡ **WebSocket Communication** - Low-latency real-time streaming
- 🎨 **Modern UI** - Responsive design with Tailwind CSS
- 🔄 **Auto-Configuration** - Automatically connects to production backend
- 📱 **Mobile-Friendly** - Works on desktop and mobile browsers

---

## 🛠️ Tech Stack

| Technology | Purpose |
|-----------|---------|
| **Vanilla JavaScript** | Zero dependencies, fast performance |
| **HTML5 Audio API** | Real-time audio processing |
| **WebSocket** | Bidirectional real-time communication |
| **Silero VAD** | Voice activity detection |
| **Tailwind CSS** | Modern responsive styling |
| **Vercel** | Global edge deployment |

---

## 🏗️ Architecture

```
Frontend (Vercel)           Backend (Cloudflare Tunnel)
┌─────────────────┐         ┌──────────────────────────┐
│                 │         │                          │
│  Browser        │◄────────┤  FastAPI Server          │
│  ├─ Audio API   │ WSS     │  ├─ Deepgram STT         │
│  ├─ Silero VAD  │         │  ├─ Ollama LLM           │
│  └─ WebSocket   │         │  └─ ElevenLabs TTS       │
│                 │         │                          │
└─────────────────┘         └──────────────────────────┘
```

---

## 🔧 Configuration

### Automatic Configuration
The app automatically detects environment:

**Local Development** (`localhost`):
- API: `http://localhost:8000`
- WebSocket: `ws://localhost:8000`

**Production** (Vercel):
- API: `https://voiceagent.rebortai.com`
- WebSocket: `wss://voiceagent.rebortai.com`

### Manual Configuration
Edit `config.js` to change backend URL:

```javascript
// Production URL
this.apiUrl = 'https://voiceagent.rebortai.com';
this.wsUrl = 'wss://voiceagent.rebortai.com';
```

---

## 🚀 Quick Start

### 1️⃣ Local Development
```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/sales-agent-frontend.git
cd sales-agent-frontend

# Open in browser (use a local server)
python -m http.server 8080
# or
npx serve

# Open http://localhost:8080
```

### 2️⃣ Deploy to Vercel

#### Option A: One-Click Deploy
[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone)

#### Option B: GitHub Integration
1. Push code to GitHub
2. Import to Vercel: https://vercel.com/new
3. Configure:
   - **Framework**: Other
   - **Build Command**: (leave empty)
   - **Output Directory**: `./`
4. Deploy!

---

## 📁 Project Structure

```
sales-agent-frontend/
├── index.html                  # Main HTML file
├── app.js                      # Application logic
├── config.js                   # Configuration management
├── silero-vad-client.js        # Voice activity detection
├── audio-worklet-processor.js  # Audio processing worklet
├── vercel.json                 # Vercel deployment config
├── .gitignore                  # Git ignore rules
└── README.md                   # This file
```

---

## 🎯 Usage

### Starting a Call
1. Click "**Start Call**" button
2. Allow microphone access when prompted
3. Wait for "**Listening...**" status
4. Speak naturally to the AI agent

### During Conversation
- 🟢 **Green**: Listening to you
- 🔵 **Blue**: AI is speaking
- 🟡 **Yellow**: Processing

### Ending a Call
- Click "**End Call**" button
- Provide optional feedback
- Review conversation transcript

---

## 🔐 Security

- ✅ **HTTPS/WSS**: All connections encrypted
- ✅ **CORS**: Properly configured for Vercel domain
- ✅ **No API Keys**: All sensitive keys on backend
- ✅ **Client-Side**: No data stored locally

---

## 🌐 Browser Support

| Browser | Version | Status |
|---------|---------|--------|
| Chrome | 90+ | ✅ Fully Supported |
| Firefox | 88+ | ✅ Fully Supported |
| Safari | 14+ | ✅ Fully Supported |
| Edge | 90+ | ✅ Fully Supported |
| Mobile Chrome | Latest | ✅ Fully Supported |
| Mobile Safari | Latest | ✅ Fully Supported |

**Requirements:**
- WebSocket support
- Web Audio API support
- MediaRecorder API support

---

## 🐛 Troubleshooting

### "Cannot connect to backend"
```javascript
// Check browser console for exact error
// Verify backend is running:
fetch('https://voiceagent.rebortai.com/health')
  .then(r => r.json())
  .then(console.log)
```

### "Microphone not working"
1. Check browser permissions (🔒 icon in address bar)
2. Reload page and allow microphone access
3. Try a different browser
4. Check system microphone settings

### "No audio from AI"
1. Check browser console for errors
2. Verify speakers/headphones are working
3. Check browser audio settings
4. Try increasing volume

### "High latency"
1. Check internet connection speed
2. Try a different network
3. Close other bandwidth-heavy apps
4. Contact backend admin

---

## 🔄 Updates & Deployment

### Making Changes
```bash
# Make your changes
git add .
git commit -m "Update: description"
git push origin main

# Vercel auto-deploys on push
```

### Manual Deploy
```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel --prod
```

---

## 📊 Performance

- **First Load**: < 2s
- **WebSocket Connect**: < 500ms
- **Audio Latency**: < 200ms
- **VAD Processing**: Real-time

**Optimizations:**
- Static files served from Vercel Edge Network
- WebSocket connection pooling
- Audio worklet for low-latency processing
- Efficient VAD with Silero model

---

## 🤝 Contributing

Contributions welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

---

## 📝 License

This project is licensed under the MIT License.

---

## 🔗 Related Projects

- **Backend**: [sales-agent-backend](https://github.com/YOUR_USERNAME/sales-agent-backend)
- **Deployment Guide**: See `DEPLOYMENT_GUIDE.md` in backend repo

---

## 📞 Support

For issues or questions:
1. Check browser console for errors
2. Verify backend health endpoint
3. Review troubleshooting section above
4. Open an issue on GitHub

---

## 🎉 Acknowledgments

- **Deepgram** - Speech-to-Text API
- **ElevenLabs** - Text-to-Speech API
- **Ollama** - Local LLM inference
- **Silero VAD** - Voice activity detection
- **Vercel** - Frontend hosting

---

**Made with ❤️ for AI-powered sales automation**

🌐 **Live Demo**: https://sales-agent-frontend.vercel.app
