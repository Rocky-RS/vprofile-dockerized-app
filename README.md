# vProfile Dockerized Application

## Project Overview

This project demonstrates how to **containerize a multi-tier Java web application using Docker and Docker Compose**.

The vProfile application is a Java-based web application that requires multiple services such as a database, caching system, and messaging service.
In this project, the entire application stack is packaged into **Docker containers**, making it portable, reproducible, and easy to deploy.

The goal of this project is to practice **DevOps containerization concepts** and run the complete application using **Docker Compose**.

---

# Architecture

The application runs as a **multi-container system**, where each service runs inside its own Docker container.

Services used in the application:

* **Application Server** – Java Spring application running on Apache Tomcat
* **Database** – MySQL 5.7 for storing application data
* **Cache** – Memcached to improve application performance
* **Message Broker** – RabbitMQ for asynchronous messaging

Architecture diagram:

User → vProfile Application (Tomcat Container)
        ↳ MySQL Container
        ↳ Memcached Container
        ↳ RabbitMQ Container

Docker Compose manages all containers and networking between them.

---

# Technologies Used

* Docker
* Docker Compose
* Java (Spring Framework)
* Apache Tomcat
* MySQL
* Memcached
* RabbitMQ
* Maven
* Linux (Ubuntu)

---

# Project Structure

```
vprofile-manual-setup
│
├── Dockerfile
├── docker-compose.yml
├── pom.xml
├── README.md
├── .gitignore
│
├── src/
│   └── main/
│       └── resources/
│
└── target/ (ignored in Git)
```

---

# Docker Container Setup

The application uses multiple containers managed by Docker Compose:

| Service      | Container Name     | Port         |
| ------------ | ------------------ | ------------ |
| vProfile App | vprofile-app       | 8080         |
| MySQL        | vprofile-mysql     | 3306         |
| Memcached    | vprofile-memcached | 11211        |
| RabbitMQ     | vprofile-rabbitmq  | 5672 / 15672 |

---

# How to Run the Project

## 1. Clone the Repository

```
git clone https://github.com/yourusername/vprofile-dockerized-app.git
cd vprofile-dockerized-app
```

---

## 2. Build Docker Image

```
docker build -t vprofile-app .
```

---

## 3. Start All Containers

```
docker compose up -d
```

This command starts:

* MySQL
* Memcached
* RabbitMQ
* vProfile Application

---

## 4. Import Database

Load the database schema and sample data:

```
docker exec -i vprofile-mysql mysql -uroot -proot accounts < src/main/resources/db_backup.sql
```

This creates required tables such as:

* user
* role
* user_role

---

# Access the Application

Application URL:

```
http://localhost:8080
```

RabbitMQ Dashboard:

```
http://localhost:15672
```

RabbitMQ default login:

```
username: guest
password: guest
```

---

# Docker Images

After building the project, Docker images include:

* MySQL
* Memcached
* RabbitMQ
* vProfile Application Image

The application image can also be pushed to Docker Hub for reuse.

---

# DevOps Concepts Practiced

This project demonstrates several DevOps concepts:

* Application containerization using Docker
* Multi-container architecture
* Service orchestration with Docker Compose
* Container networking
* Docker image creation
* Image publishing to Docker Hub
* Running full application stacks locally

---

# Learning Outcome

After completing this project, the following skills were practiced:

* Packaging Java applications inside containers
* Running dependent services using Docker Compose
* Managing container networks
* Building reproducible environments
* Preparing applications for cloud deployment

---

# Future Improvements

Possible improvements to this project:

* Deploy containers on AWS EC2
* Use Kubernetes for container orchestration
* Add CI/CD pipeline using Jenkins or GitHub Actions
* Use Docker volumes for persistent storage
* Implement load balancing for scaling

---

