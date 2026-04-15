# VS Code AI Integration Feedback Analyzer

## 📋 Interview Task Overview

Welcome to the VS Code interview project!

Your task is to build a web application that tracks and analyzes feedback themes about VS Code's AI integrations to aid the product team in better prioritization and decision-making.

### 🎯 Project Goals

Build a web application that can:

- **Analyze feedback themes** from various sources about VS Code's AI features
- **Visualize feedback trends** and common pain points
- **Categorize and track** user sentiment and feature requests
- **Provide insights** into what users love and what needs improvement

### 📊 Data Sources

#### Included Sample Dataset

- [`vscode_ai_feedback.csv`](./vscode_ai_feedback.csv) – Survey feedback about VS Code AI features (included in this repo). You can start by:
  - Parsing it into a data model (e.g., sentiments, themes, feature requests)
  - Deriving categories (e.g., usability, performance, accuracy, UI, trust)
  - Surfacing top recurring themes / pain points / praise

#### Optional Additional Sources (Integrate If You Have Time)

These are NOT required, but you may extend the app to ingest them for richer insights:

- **Hacker News Discussions** – Threads discussing VS Code + AI integration (e.g., via HN API or manual export)
- **GitHub Issues** – AI-related issues or feature requests from the [VS Code repo](https://github.com/microsoft/vscode/issues)
- **Other Sources** – Blog posts, social media sentiment, changelogs, release notes, user studies, etc.

Feel free to design an ingestion pipeline so that additional sources can be plugged in later (e.g., abstraction over a common FeedbackItem interface or source tags for filtering).

### 🛠️ Technology Stack

**You're welcome to use any tools you prefer** - it doesn't have to be VS Code and Copilot! Feel free to use your own machine and development environment if you'd prefer.

However, if you'd like to use the provided setup, we have this repository with starter code and a Codespace that includes a Copilot account for your convenience.

You have full freedom to choose your tech stack, but we've provided a **Next.js starter project** in this repository with a pre-configured development environment if you'd like to use it.

**Suggested Stack (Optional):**

- **Frontend**: Next.js, React, TypeScript
- **Styling**: Tailwind CSS

### Included Starter App

This repo already includes a starter web app in **`feedback-tracker/`** built with:

- **Next.js 16**
- **React 19**
- **TypeScript**
- **Tailwind CSS 4**

To run it locally after setup:

```bash
cd interview-feedback-analyzer/feedback-tracker
npm install
npm run dev
```

Then open http://localhost:3000.

## 🚀 Quick Setup Instructions

**📝 IMPORTANT NOTE:** Please complete the environment setup before your interview, but **do not start coding yet**. The coding portion will be done during the interview session.

### ⚡ Option 1: GitHub Codespaces (Recommended)

**⚠️ IMPORTANT: Please set this up BEFORE your interview!**

1. **Fork this repository** to your GitHub account
2. **Create a Codespace**:
   - Click the green **"Code"** button
   - Select **"Codespaces"** tab
   - Click **"Create codespace on main"**
3. **Wait for setup** (first-time setup takes 5-10 minutes)
4. **Verify installation**:
   ```bash
   node --version  # Should show v22.x or newer
   npm --version   # Should show the bundled npm version
   ```

### 🖥️ Option 2: Local Development with VS Code

1. **Prerequisites**:

   - Install [VS Code](https://code.visualstudio.com/)
   - Install [Docker Desktop](https://www.docker.com/products/docker-desktop/)
   - Install [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)

2. **Setup**:

   ```bash
   git clone <your-forked-repo-url>
   cd interview-feedback-analyzer
   ```

3. **Open in Dev Container**:
   - Open the project in VS Code
   - Press `Cmd+Shift+P` (Mac) or `Ctrl+Shift+P` (Windows/Linux)
   - Type: **"Dev Containers: Reopen in Container"**
   - Wait for container to build and start

## 🏗️ Development Environment

### What's Included

The devcontainer comes pre-configured with:

**🤖 AI Coding Assistants:**

- GitHub Copilot & Copilot Chat

**⚙️ Development Tools:**

- Node.js 22 LTS with TypeScript
- Next.js 16 and React 19 development tooling
- ESLint and Prettier for code quality
- Tailwind CSS 4 for styling
- npm as the default package manager for this repo, with pnpm also available

**🔌 VS Code Extensions:**

- Next.js and React development tools
- Auto-formatting and linting
- Path intellisense and productivity extensions

### 🌐 Port Forwarding

The following ports are automatically available:

- **3000** - Next.js development server
- **3001** - Alternative development server
- **8080** - Additional services

## 🔍 Data Sources & Research

### Survey Feedback

- Attached is a sample CSV with survey feedback about VS Code's agent mode

### Hacker News Threads

- Search for discussions about "VS Code AI" or "GitHub Copilot"
- Look for user experiences and feature requests

### GitHub Issues

- Check the [VS Code repository](https://github.com/microsoft/vscode/issues)
- Filter for AI-related issues and user feedback
- Look for feature requests and bug reports
