#!/bin/bash
echo "🧪 Testing YouTube processing..."
curl -X POST http://localhost:5173/api/ingest \
  -H "Content-Type: application/json" \
  -d '{"source": "youtube", "url": "https://www.youtube.com/watch?v=dQw5w9WgXcQ"}' \
  --max-time 30
echo ""
echo "✅ Test complete. Check the response above."
