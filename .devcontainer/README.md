# Development Container Configuration

This repository includes a devcontainer configuration optimized for Next.js web development with AI coding assistants.

## What's Included

### Base Environment

- **Node.js 20** with TypeScript support (installed via devcontainer feature)
- **npm** for package management
- **Git** (core)

### VS Code Extensions

- **GitHub Copilot** & **Copilot Chat** - AI pair programming
- **Next.js/React Tools** - Enhanced development experience
- **ESLint & Prettier** - Code formatting and linting
- **Tailwind CSS IntelliSense** - Utility-first CSS framework support
- **Auto Rename Tag** - Automatically rename paired HTML/JSX tags
- **Path Intellisense** - Autocomplete for file paths

### Development Tools

- **Next.js**, **ESLint**, **Prettier**, and **TypeScript** provided through workspace dependencies

## Getting Started

### Using GitHub Codespaces

1. Click the "Code" button in your repository
2. Select "Codespaces" tab
3. Click "Create codespace on main"
4. Wait for the container to build and setup to complete

### Using VS Code Dev Containers

1. Install the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
2. Open the repository in VS Code
3. Press `Cmd+Shift+P` (Mac) or `Ctrl+Shift+P` (Windows/Linux)
4. Type "Dev Containers: Reopen in Container"
5. Select the command and wait for the container to build

## Port Forwarding

The following ports are automatically forwarded:

- **3000** - Next.js development server (default)
- **3001** - Alternative development server
- **8080** - Additional web server port

## Authentication Setup

GitHub Copilot should work automatically if you're signed into GitHub in VS Code.

## Creating a New Next.js Project

Once your devcontainer is running:

```bash
# Create a new Next.js app
npx create-next-app@latest my-app --typescript --tailwind --eslint --app

# Navigate to your project
cd my-app

# Start development server
npm run dev
# or use your preferred package manager
```

## Customization

- **Extensions**: Modify the `extensions` array in `.devcontainer/devcontainer.json`
- **System packages**: Update the `Dockerfile`
- **CLI tools**: Modify `.devcontainer/setup.sh`
- **VS Code settings**: Update the `settings` object in the devcontainer configuration

## Troubleshooting

### Container won't start

- Ensure Docker is running on your machine
- Try rebuilding the container: `Dev Containers: Rebuild Container`

### Extensions not loading

- Check the extension IDs in `devcontainer.json`
- Some extensions may require manual installation or authentication

### CLI tools not working

- Ensure the setup script completed: `bash .devcontainer/setup.sh`

### Using SSH keys

- By default, the container relies on the forwarded SSH agent from VS Code/Codespaces.
- If you need to mount local SSH keys, create a `.devcontainer/devcontainer.local.json` with a `mounts` entry tailored to your host platform (for example, `${localEnv:USERPROFILE}` on Windows).

## Performance Tips

- Use `npm ci` for reproducible installs when a `package-lock.json` is present
- Configure additional mounts in `.devcontainer/devcontainer.local.json` if you need direct access to host files
- Use regular git commands for repository operations
