# Flask + Express Deployment Using Terraform

## Overview

This project deploys:

- Flask Backend on Port 5000
- Express Frontend on Port 3000

Both applications run on a single EC2 instance.

## Prerequisites

- AWS Account
- Terraform >= 1.5
- AWS CLI configured

## Files

- main.tf
- variables.tf
- outputs.tf
- backend.tf
- userdata.sh

## Deployment

Initialize Terraform:

```bash
terraform init
```

Validate:

```bash
terraform validate
```

Plan:

```bash
terraform plan
```

Apply:

```bash
terraform apply
```

Destroy:

```bash
terraform destroy
```

## Access

Frontend:

```text
http://<PUBLIC_IP>:3000
```

Backend:

```text
http://<PUBLIC_IP>:5000
```