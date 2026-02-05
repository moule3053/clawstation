# ClawStation ⚡

The fastest way to deploy a production-ready OpenClaw instance on any VPS.

## 🚀 60-Second Setup

1. Get a fresh Ubuntu VPS (Hetzner, DigitalOcean, etc.)
2. Run this command:
   ```bash
   curl -sSL https://raw.githubusercontent.com/mulugeta/clawstation/main/deploy.sh | bash
   ```
3. Follow the prompts to add your API keys.

## 📦 What's Included?

- **Hardened Docker Setup:** Runs OpenClaw in a secure, isolated container.
- **Auto-Config:** Automatically generates your `config.json` and workspace structure.
- **Secure by Default:** Pre-configured with sane defaults to prevent common leaks.
- **Persistence:** Your memory and files are mapped to the host for easy backups.

## 🛠️ Requirements

- A Linux VPS (Ubuntu 22.04+ recommended)
- Docker & Docker Compose (installed automatically by the script)

---
Built by [Dr. Mulu](https://github.com/mulugeta) using Aibeger.
