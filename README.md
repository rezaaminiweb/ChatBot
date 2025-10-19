# AI Chatbot - Powered by GPT-4

A powerful full-stack chatbot application built with Next.js 14, TypeScript, and OpenAI's GPT-4 API. Features a modern, responsive UI with real-time messaging capabilities.

## 🚀 Quick Setup Guide

### Step 1: Get Your OpenAI API Key

1. **Visit OpenAI Platform**: Go to [https://platform.openai.com/api-keys](https://platform.openai.com/api-keys)
2. **Sign up/Login**: Create an account or log in to your existing account
3. **Create API Key**: Click "Create new secret key"
4. **Copy the Key**: Save your API key somewhere safe (you won't be able to see it again)

### Step 2: Configure Your API Key

1. **Open the environment file**:
   ```bash
   nano .env.local
   ```
2. **Replace the placeholder** with your actual API key:

   ```env
   OPENAI_API_KEY=sk-your-actual-api-key-here
   ```

3. **Save the file** and restart your development server

### Step 3: Start the Application

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser and start chatting!

## Features

- 🤖 **GPT-4 Integration**: Powered by OpenAI's most advanced language model
- 💬 **Real-time Chat**: Instant messaging with typing indicators
- 🎨 **Modern UI**: Beautiful, responsive design with Tailwind CSS
- 📱 **Mobile Friendly**: Optimized for all device sizes
- 🔄 **Message History**: Maintains conversation context
- ⚡ **Fast Performance**: Built with Next.js 14 App Router
- 🛡️ **Type Safety**: Full TypeScript support
- 🎯 **Error Handling**: Comprehensive error management with helpful setup guides

## Prerequisites

- Node.js 18+
- npm or yarn
- OpenAI API key (get it from [OpenAI Platform](https://platform.openai.com/api-keys))

## Installation

1. **Install dependencies**

   ```bash
   npm install
   ```

2. **Set up environment variables**

   ```bash
   cp .env.example .env.local
   ```

   Edit `.env.local` and add your OpenAI API key:

   ```env
   OPENAI_API_KEY=your_openai_api_key_here
   OPENAI_MODEL=gpt-4
   OPENAI_MAX_TOKENS=2000
   OPENAI_TEMPERATURE=0.7
   ```

3. **Start the development server**

   ```bash
   npm run dev
   ```

4. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

## Configuration

### Environment Variables

| Variable             | Description                   | Default  |
| -------------------- | ----------------------------- | -------- |
| `OPENAI_API_KEY`     | Your OpenAI API key           | Required |
| `OPENAI_MODEL`       | OpenAI model to use           | `gpt-4`  |
| `OPENAI_MAX_TOKENS`  | Maximum tokens per response   | `2000`   |
| `OPENAI_TEMPERATURE` | Response creativity (0.0-2.0) | `0.7`    |

### Model Options

You can use different OpenAI models by changing the `OPENAI_MODEL` variable:

- `gpt-4` - Most capable model (recommended)
- `gpt-4-turbo` - Faster version of GPT-4
- `gpt-3.5-turbo` - Faster and cheaper alternative

## Project Structure

```
src/
├── app/
│   ├── api/
│   │   └── chat/
│   │       └── route.ts          # API endpoint for chat
│   ├── globals.css               # Global styles
│   ├── layout.tsx                # Root layout
│   └── page.tsx                  # Home page
├── components/
│   └── ChatInterface.tsx         # Main chat component
└── types/
    └── chat.ts                   # TypeScript interfaces
```

## API Endpoints

### POST /api/chat

Send a message to the chatbot and receive a response.

**Request Body:**

```json
{
  "messages": [
    {
      "role": "user",
      "content": "Hello, how are you?"
    }
  ]
}
```

**Response:**

```json
{
  "response": "Hello! I'm doing well, thank you for asking. How can I help you today?"
}
```

## Customization

### Styling

The application uses Tailwind CSS for styling. You can customize the appearance by modifying the classes in the components.

### Chat Behavior

Modify the chat behavior by adjusting the OpenAI parameters in the API route (`src/app/api/chat/route.ts`).

### UI Components

The main chat interface is in `src/components/ChatInterface.tsx`. You can extend or modify this component to add new features.

## Deployment

### Vercel (Recommended)

1. Push your code to GitHub
2. Connect your repository to Vercel
3. Add your environment variables in Vercel dashboard
4. Deploy!

### Other Platforms

The application can be deployed to any platform that supports Next.js:

- Netlify
- Railway
- DigitalOcean App Platform
- AWS Amplify

## Troubleshooting

### Common Issues

1. **"OpenAI API key is not configured"**

   - Make sure your `.env.local` file exists and contains the correct API key
   - Restart your development server after adding the environment variable

2. **"Failed to get response from OpenAI"**

   - Check if your API key is valid and has sufficient credits
   - Verify your internet connection
   - Check the OpenAI service status

3. **Build errors**

   - Make sure all dependencies are installed: `npm install`
   - Check for TypeScript errors: `npm run build`

## Getting Help

If you encounter any issues or have questions, please:

1. Check the troubleshooting section above
2. Make sure your API key is correctly set up
3. Verify you have sufficient OpenAI credits
4. Check the [OpenAI Status Page](https://status.openai.com/)

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Commit your changes: `git commit -am 'Add some feature'`
4. Push to the branch: `git push origin feature-name`
5. Submit a pull request

## License

This project is open source and available under the [MIT License](LICENSE).

---

Built with ❤️ using Next.js, TypeScript, and OpenAI
