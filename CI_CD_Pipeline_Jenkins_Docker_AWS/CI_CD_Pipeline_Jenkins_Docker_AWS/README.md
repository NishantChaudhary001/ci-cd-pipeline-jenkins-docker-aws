# CI/CD Pipeline — Jenkins + Docker + AWS (Fresher Project)

**Short description**
This repository demonstrates a simple, resume-ready end-to-end CI/CD pipeline for a containerized web application.
The pipeline uses **Jenkins** to build, test, and deploy a Docker image to an **AWS EC2** instance. Config and scripts are written to be easy to follow and adapt.

**Highlights (what to put on your resume)**
- Implemented a CI/CD pipeline using Jenkins and Docker for automated build, test, and deploy.
- Containerized a Node.js application and deployed Docker containers to AWS EC2 via SSH.
- Included sample `Jenkinsfile`, deployment scripts, and infra placeholders for learning and demonstration.

---

## Tech stack
- Node.js (Express)
- Docker
- Jenkins (Declarative Pipeline)
- Bash (deployment scripts)
- Git & GitHub
- AWS EC2 (for target host)

## Folder structure
```
CI_CD_Pipeline_Jenkins_Docker_AWS/
├── app/
│   ├── app.js
│   ├── package.json
│   └── Dockerfile
├── jenkins/
│   └── Jenkinsfile
├── scripts/
│   └── deploy_to_ec2.sh
├── .gitignore
└── README.md
```

## How this works (high level)
1. Developer pushes code to GitHub.
2. Jenkins pipeline (configured with GitHub webhook) checks out code, builds Docker image, runs tests, and pushes the image or copies artifacts.
3. Jenkins connects to the target AWS EC2 instance over SSH and runs `docker` commands to update the container.

## Quick start (local testing)
1. Build and run locally:
   ```bash
   cd app
   docker build -t ci-demo-app:local .
   docker run -p 3000:3000 ci-demo-app:local
   ```
   Visit http://localhost:3000

2. Jenkins setup (summary):
   - Install Jenkins and Docker on Jenkins server (or use Jenkins Docker image).
   - Install "SSH Agent" and "Docker" plugins as needed.
   - Create credentials:
     - GitHub access token (if private repo)
     - SSH private key credential for EC2 (ID: `ec2-ssh`)
   - Create a pipeline job and point it at this repository, or use a multibranch pipeline.
   - Use the included `jenkins/Jenkinsfile` as pipeline definition.

3. Deployment to EC2 (example):
   - Update `scripts/deploy_to_ec2.sh` with your EC2 user, host, and the path to the SSH key; or configure Jenkins to use an SSH credential.
   - The script will SSH to EC2, pull the image (or build remotely), and restart the container.

## Files to customize before production use
- `scripts/deploy_to_ec2.sh`: update `EC2_USER`, `EC2_HOST`, and `SSH_KEY_PATH` or switch to Jenkins credentials.
- `jenkins/Jenkinsfile`: adjust registry push steps if you use Docker Hub / ECR.
- Add unit tests and expand pipeline stages for production readiness.

## Resume-ready project description
> Implemented a reusable Jenkins-based CI/CD pipeline to automate building, testing, and deploying a containerized Node.js application to AWS EC2. Built Docker images, automated remote deploys via SSH, and provided clear documentation for reproduction.

---
*Note: This is a learning/demo repository intended for resume/portfolio use. Replace placeholders (SSH keys, hostnames) with your environment values when deploying.*
