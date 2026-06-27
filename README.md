# 1: Deploy Flask and Express on a Single EC2 Instance Using Terraform

## Objective

Deploy both the Flask backend and the Express frontend on a single AWS EC2 instance using Terraform.

## Prerequisites

* AWS Account
* Terraform
* AWS CLI
* Git

## Steps

1. Create an EC2 instance using Terraform.
2. Configure the instance using a user data script.
3. Install Python and Node.js.
4. Clone the Flask and Express repositories.
5. Install application dependencies.
6. Start both applications.
7. Verify that both applications are running.

## Terraform Files

* main.tf
* variables.tf
* outputs.tf
* provider.tf
* userdata.sh


# 2: Deploy Flask and Express on Separate EC2 Instances Using Terraform

## Objective

Deploy the Flask backend and Express frontend on separate EC2 instances using Terraform.

## Prerequisites

* AWS Account
* Terraform
* AWS CLI
* Git

## Steps

1. Create a VPC and networking resources.
2. Create security groups.
3. Launch one EC2 instance for Flask.
4. Launch another EC2 instance for Express.
5. Configure both instances using user data scripts.
6. Install required dependencies.
7. Start both applications.
8. Verify communication between the instances.

## Terraform Files

* provider.tf
* main.tf
* variables.tf
* outputs.tf
* userdata-flask.sh
* userdata-express.sh


# 3: Deploy Flask and Express Using Docker, ECR, ECS and Terraform

## Objective

Deploy the Flask backend and Express frontend as Docker containers using AWS ECR, ECS, VPC and Application Load Balancer with Terraform.

## Prerequisites

* AWS Account
* Terraform
* Docker
* AWS CLI
* Git

## Steps

1. Create ECR repositories using Terraform.
2. Build Docker images.
3. Push Docker images to ECR.
4. Create VPC, subnets and security groups.
5. Create an ECS Cluster.
6. Create ECS Task Definitions and Services.
7. Configure an Application Load Balancer.
8. Deploy both applications.
9. Verify access through the Load Balancer.

## Terraform Files

* provider.tf
* main.tf
* variables.tf
* outputs.tf
* ecr.tf
* ecs.tf
* alb.tf
* vpc.tf
