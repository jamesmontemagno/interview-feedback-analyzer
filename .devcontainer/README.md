# Development Container Configuration

This repository includes a dev container tailored for the interview feedback analyzer app.

## What's Included

### Base Environment

- **Node.js 22 LTS**
- **npm** as the default package manager for this repo
- **pnpm** available optionally
- **Git** and common build tools

### Framework Tooling

- **Next.js 16** development support
- **React 19** and TypeScript tooling
- **ESLint** and **Prettier**
- **Tailwind CSS** IntelliSense

### VS Code Extensions

- **GitHub Copilot** and **Copilot Chat**
- **Prettier**
- **Tailwind CSS IntelliSense**
- **Auto Rename Tag**
- **Path Intellisense**
- **Playwright**

## Getting Started

### Using GitHub Codespaces

1. Open the repository on GitHub
2. Create a Codespace from the main branch
3. Wait for the post-create setup to finish
4. Run the app from the project folder:

```bash
cd /workspaces/interview-feedback-analyzer/feedback-tracker
npm run dev
```

### Using VS Code Dev Containers

1. Install the Dev Containers extension in VS Code
2. Open the repository
3. Run the **Dev Containers: Reopen in Container** command
4. After the container finishes building, start the app:

```bash
cd /workspaces/interview-feedback-analyzer/feedback-tracker
npm run dev
```

## Port Forwarding

The following ports are forwarded automatically:

- **3000** — primary Next.js development server
- **3001** — alternate app port
- **8080** — extra web service port

## Customization

- Update extension settings in **.devcontainer/devcontainer.json**
- Add system packages in **.devcontainer/Dockerfile**
- Adjust bootstrap steps in **.devcontainer/setup.sh**

## Troubleshooting

- Rebuild the container if tool versions look stale
- Confirm the setup script completed successfully
- Verify that Node and npm are available with `node --version` and `npm --version`

