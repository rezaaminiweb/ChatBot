#!/bin/bash

echo "🤖 AI Chatbot Setup Script"
echo "=========================="
echo ""

# Check if .env.local exists
if [ ! -f ".env.local" ]; then
    echo "❌ .env.local file not found!"
    echo "Creating .env.local from template..."
    cp .env.example .env.local
    echo "✅ .env.local created!"
else
    echo "✅ .env.local file found!"
fi

echo ""
echo "🔑 To complete the setup:"
echo "1. Get your API key from: https://platform.openai.com/api-keys"
echo "2. Edit .env.local and replace 'your_openai_api_key_here' with your actual API key"
echo "3. Run: npm run dev"
echo ""
echo "📝 Current .env.local content:"
echo "================================"
cat .env.local
echo "================================"
echo ""
echo "💡 Tip: Use 'nano .env.local' to edit the file"
