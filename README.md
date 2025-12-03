# Modular Terraform AWS Infrastructure (EC2) + Flask Deployment

This project contains a fully modular Terraform configuration that deploys:

- A custom VPC  
- A public subnet  
- An Internet Gateway + Route Table  
- A security group for SSH and Flask  
- An EC2 instance running a Flask application  
- Automated provisioning of Python, Flask, and a virtual environment  
- Automatic upload and execution of `app.py`  

It is structured for production use for testing purposes

## 📂 Project Structure
│
├── README.md
├── .gitignore
│
├── main.tf # Calls all modules
├── provider.tf # AWS provider config
├── variables.tf # Input variables
├── outputs.tf # Outputs
├── versions.tf # Terraform + provider constraints
│
├── modules/
│ ├── vpc/ # Networking layer
│ ├── security/ # Key pairs + security groups
│ ├── compute/ # EC2 instance + provisioning
│
└── app/
└── app.py # Flask application

## 🚀 Deployment Steps

### 1. Initialize Terraform
```sh
terraform init
```

### 2. Validate
```sh
terraform validate
```

### 3. Apply
```sh
terraform apply
```

### 4. Access Your Flask App  
Once deployed, Terraform will output something like:

```
flask_url = http://<public-ip>:5000
```

Open it in your browser to confirm it's running.

If the app isn't running, that is because terraform exited the shell after all commands have been fully executed.

SSH into your instance 
ssh -i /path/to/your-key.pem ec2-user@your-instance-public-dns-or-ip

Execute the following commands
cd /home/ubuntu/flaskapp
source venv/bin/activate
python3 app.py

YOUR APP IS NOW RUNNING !!!

## 🖼️ Architecture Diagram
![Architecture Diagram](image.png)