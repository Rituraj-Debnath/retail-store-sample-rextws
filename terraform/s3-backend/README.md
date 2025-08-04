# S3 Backend Setup

This directory contains the Terraform configuration to create the S3 bucket for storing Terraform state with native S3 state locking.

## 🚀 Quick Setup

### 1. Deploy the S3 Backend Infrastructure

```bash
cd s3-backend
terraform init
terraform plan
terraform apply
```

### 2. Configure Backend in Main Terraform Code

After the S3 bucket is created, copy the backend configuration:

```bash
# Copy the backend configuration to your main terraform directory
cp backend.tf.example ../backend.tf

# Update the bucket name in backend.tf if needed
```

### 3. Initialize Main Terraform with Backend

```bash
cd ..
terraform init  # This will migrate state to S3 backend
```

## 📋 What Gets Created

- **S3 Bucket** with versioning enabled
- **Object Lock Configuration** for native state locking
- **Encryption** enabled (AES256)
- **Public Access Block** for security

## 🔧 Features

- **Native S3 State Locking** - No DynamoDB required
- **Versioning** - State file history
- **Encryption** - State files encrypted at rest
- **Security** - Public access blocked

## 🧹 Cleanup

To destroy the S3 backend (only after removing backend from main code):

```bash
terraform destroy
```
