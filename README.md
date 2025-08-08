# 🧪 Containerised n8n Setup

This repository provides a self-contained development environment for [n8n](https://n8n.io), a powerful workflow automation tool, using Docker Compose and an Nginx reverse proxy. You can:

- Build and test workflows locally in a Docker container
- Push and track `.n8n/` workflow changes via Git
- Deploy to a server with a single script

---

## 🚀 Getting Started (Local Development)

### 🔧 Prerequisites

- Docker CLI installed  
  You can use:

  - [Rancher Desktop](https://rancherdesktop.io/)
  - [Colima](https://github.com/abiosoft/colima)  
    **Do not use Docker Desktop**

- Git

---

### 📁 Project Structure

```bash
containerised_n8n/
├── .env                 # Auth and configuration
├── .n8n/                # Workflow data (version controlled)
├── nginx/
│   └── default.conf     # Nginx reverse proxy to n8n
├── docker-compose.yml   # Runs n8n + nginx
├── deploy.sh            # Optional deploy script
└── README.md
```

## When ready to deploy to a VPS

1. SSH into your server
2. Clone the repo

`git clone https://github.com/<your-org>/containerised_n8n.git`
`cd containerised_n8n`
`sh ./deploy.sh`

This should get it up and running.

## OTher important things to remember

1. there is a hidden file called .env at the root of this repo. It holds the environment variables required for this to function properly (or will eventually).

Keep those keys and secrets safe.
