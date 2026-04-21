## 🚀 Terraform AWS Deployment of Containerized Next.js Application

This project demonstrates end-to-end deployment of a **Next.js web application** on AWS using **Terraform** and **Docker-based automation**.

---

## 🧱 Architecture

Terraform → AWS EC2 → GitHub → Docker Build → Docker Container → Web Application

---

## ⚙️ Tech Stack

- Terraform – Infrastructure as Code  
- AWS EC2 – Cloud compute service  
- Docker – Containerization platform  
- Node.js – Application runtime  
- Linux (Ubuntu) – Server environment  

---

## 📌 Features

- Automated infrastructure provisioning using Terraform  
- Automated application deployment from GitHub  
- Containerized application using Docker  
- Docker image built and executed directly on EC2  
- Port mapping configured to expose application via port 80  
- Idempotent deployment with container cleanup logic  

---

## ▶️ How It Works

1. Terraform provisions an EC2 instance and security group  
2. EC2 executes a user-data script during initialization  
3. Docker and Git are installed automatically  
4. Application source code is cloned from GitHub  
5. Docker image is built from the application  
6. Existing containers are stopped and removed  
7. A new container is started and exposed on port 80  

---

## 🚀 Deployment Steps

```bash
terraform init
terraform plan
terraform apply
```

---

## 🌐 Access Application

After deployment, open:

```
http://http://15.206.81.26/
```

---

## 🧹 Cleanup

To destroy infrastructure:

```bash
terraform destroy
```

---

## 🧠 Key Learnings

- Infrastructure as Code using Terraform  
- Automating cloud deployments  
- Building and running Docker containers on cloud instances  
- Handling container lifecycle and port conflicts  
- Debugging real-world deployment issues  

---

## 📬 Author

**Pasindu Jayasekara**  
GitHub: https://github.com/PasinduJayasekara
