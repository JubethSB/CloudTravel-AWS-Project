# ✈️ CloudTravel: Microservices Routing on AWS

## 📖 Project Overview
**CloudTravel** is a scalable Travel Booking Platform designed with a **Microservices Architecture**. Unlike a monolithic application, this project segregates distinct business functions (Flights, Hotels, VIP Services) into separate EC2 compute instances, managed by a centralized Application Load Balancer (ALB).

The goal was to demonstrate **Path-Based Routing**, **High Availability**, and **Linux Automation**.

---

## 🏗️ Architecture Design
![Load Balancer Rules](Screenshots/aws-alb-rules.jpg)

* **Frontend/Routing:** AWS Application Load Balancer (Layer 7)
* **Service A (Flights):** Dedicated EC2 instance hosting real-time flight data (`/flights`).
* **Service B (Hotels):** Dedicated EC2 instance hosting booking interfaces (`/hotels`).
* **Service C (VIP):** Dedicated EC2 instance hosting premium member services (`/vip`).
* **Network:** Custom VPC with 3 Public Subnets across 3 Availability Zones (us-east-1a, 1b, 1c).

---

## 📸 Application Screenshots

### 1. Flights Microservice
*Routed via `/flights`*
![Flights Service](Screenshots/service-flights.jpg)

### 2. Hotels Microservice
*Routed via `/hotels`*
![Hotels Service](Screenshots/service-hotels.jpg)

### 3. VIP Lounge
*Routed via `/vip`*
![VIP Service](Screenshots/service-vip.jpg)

---

## 🔧 Technical Implementation

### 1. VPC Network Setup
* **CIDR:** 10.0.0.0/16
* **Subnets:** 3 Public Subnets for high availability.
* **Security Groups:** Configured to allow HTTP (80) from 0.0.0.0/0 and SSH (22) from My IP only.

### 2. Load Balancer Logic
The ALB uses **Listener Rules** to inspect the URL path:
* `IF path == /flights*` → **Forward to Target Group A (M1)**
* `IF path == /hotels*` → **Forward to Target Group B (M2)**
* `IF path == /vip*` → **Forward to Target Group C (M3)**
* `Default` → **Forward to Main Landing Page**

### 3. Automation
* EC2 instances were provisioned using **User Data** Bash scripts to automatically install Apache Web Server, configure permissions, and deploy the HTML/CSS application code upon boot.

---

## 🚀 How to Replicate
1.  Launch 3 Ubuntu EC2 Instances.
2.  Inject the provided `setup_servers.sh` script into User Data.
3.  Configure Target Groups for port 80.
4.  Create an Application Load Balancer with Path-Based Routing rules.