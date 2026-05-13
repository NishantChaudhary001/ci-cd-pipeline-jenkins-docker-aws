# CI/CD Pipeline using Jenkins, Docker & AWS

## 🔧 Tech Stack
Jenkins | Docker | AWS EC2 | Node.js | Bash/Shell Scripting | Git

## 📌 Project Overview
A fully automated CI/CD pipeline that builds, containerizes, 
and deploys a Node.js application to AWS EC2 with zero downtime.

## ⚙️ Features
- Automated build triggers via GitHub webhook on every push
- Docker containerization with custom images
- Zero-downtime deployment using shell scripts on AWS EC2
- Automated rollback on deployment failure
- Reduced deployment time by ~60%

## 🚀 How It Works
1. Developer pushes code to GitHub
2. Jenkins webhook triggers the pipeline automatically
3. Jenkins builds the Docker image
4. Image is pushed and deployed to AWS EC2
5. Health check runs to verify deployment

