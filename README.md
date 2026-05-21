# DoD AWS Secure Infrastructure with Terraform

## Project Overview

This project is a production-style AWS cloud security infrastructure deployment built using Terraform and inspired by DoD Risk Management Framework (RMF) security principles.

The environment demonstrates secure infrastructure provisioning, centralized audit logging, governance controls, threat detection, compliance monitoring, and modular Infrastructure as Code (IaC) design.

This project was built to simulate real-world Cloud Engineering / DevOps / DevSecOps infrastructure deployment practices in AWS.

---

## Architecture Highlights

This deployment includes:

- Multi-environment infrastructure (Development & Production)
- Modular Terraform architecture
- Remote Terraform backend with S3 + DynamoDB locking
- Secure VPC networking
- Public and private subnet design
- NAT Gateway for controlled outbound access
- Internet Gateway
- Route tables and route associations
- S3 VPC endpoint
- IAM governance with permission boundaries
- Developer IAM role
- CI/CD IAM role
- Centralized S3 logging
- CloudTrail audit logging
- CloudWatch log analysis
- CloudWatch alarms
- SNS security alerting
- GuardDuty threat detection
- Security Hub centralized findings
- AWS Config compliance monitoring
- AWS Config managed compliance rules

---

## Architecture Diagram

```text
                          Internet
                              |
                       Internet Gateway
                              |
                +-----------------------------+
                |         Public Subnets      |
                |                             |
                |      NAT Gateway            |
                +-----------------------------+
                              |
                +-----------------------------+
                |        Private Subnets      |
                |                             |
                |   Internal Application Tier |
                +-----------------------------+

                      Logging / Security Layer
                              |
      ------------------------------------------------------------
      |                     |                    |               |
  CloudTrail           CloudWatch           GuardDuty       Security Hub
      |                     |                    |               |
      ------------------------------------------------------------
                              |
                          S3 Log Bucket
                              |
                         AWS Config Rules
Terraforom Project Structure

terraform/
│
├── bootstrap/
│   └── backend-bootstrap.tf
│
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── iam/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── security/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── logging/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── environments/
│   ├── dev/
│   ├── prod/
│   └── security/
│
└── policies/

Technology Used

_Technologies Used
_Cloud Platform
_AWS
_Infrastructure as Code
_Terraform
_AWS Services
_VPC
_Subnets
_Internet Gateway
_NAT Gateway
_Route Tables
_Security Groups
_VPC Endpoints
_S3
_DynamoDB
_IAM
_CloudTrail
_CloudWatch
_SNS
_GuardDuty
_Security Hub
_AWS Config
_Security Controls Implemented
_IAM Governance

Implemented custom IAM governance with:

_Developer role
_CI/CD role
_Permission boundaries

Restricted actions include:

_IAM role deletion
_IAM policy deletion
_CloudTrail deletion
_CloudTrail stop logging
_GuardDuty deletion
_Security Hub disablement
_Config recorder deletion
_T_hreat Detection

GuardDuty provides:

_suspicious API activity detection
_anomaly monitoring
_credential compromise detection
_Compliance Monitoring

AWS Config monitors:

_encrypted EBS compliance
_S3 public access violations
_I_AM policy hygiene
_continuous resource configuration tracking
_Audit Logging

CloudTrail captures:

_API calls
_IAM actions
_console logins
_infrastructure changes
_Monitoring & Alerting

CloudWatch detects:

Root account login
Unauthorized API calls

SNS sends security alert notifications.

Terraform Backend Design

Terraform remote backend includes:

S3 State Storage

Used for:

centralized Terraform state
persistent infrastructure tracking
DynamoDB Locking

Used to prevent:

concurrent Terraform applies
state corruption
deployment race conditions

Deployment Workflow
1. Bootstrap Backend
_cd terraform/bootstrap
_terraform init
_terraform apply

2. Deploy Development Environment
cd terraform/environments/dev
_terraform init
_terraform fmt -recursive
_terraform validate
_terraform plan
_terraform apply

3. Deploy Production Environment
cd terraform/environments/prod
_terraform init
_terraform fmt -recursive
_terraform validate
_terraform plan
_terraform apply

Troubleshooting Challenges Solved
_Terraform Backend Failure

Issue:

_S3 backend bucket not found

Fix:
_Bootstrap backend first.

AWS Profile Error

Issue:

_failed to get shared config profile

Fix:
_Removed hardcoded provider profiles.

Partial Terraform Apply

Issue:

_EntityAlreadyExists
_ResourceAlreadyExists

Fix:
_Used Terraform import to bring existing resources into state.

Git Bash Path Conversion Issue

Issue:

/aws/cloudtrail/path converted into Windows path

Fix:

MSYS_NO_PATHCONV=1
AWS Config Delivery Failure

Issue:

InsufficientDeliveryPolicyException

Fix:
Updated S3 bucket policy to allow AWS Config write access.

S3 Destroy Failure

Issue:

BucketNotEmpty

Fix:

force_destroy = true
Skills Demonstrated
Cloud Engineering
AWS networking
IAM governance
VPC architecture
subnetting
route design
centralized logging
DevOps
Infrastructure as Code
Terraform modules
remote state management
environment isolation
repeatable deployments
DevSecOps / Cloud Security
GuardDuty
Security Hub
AWS Config
CloudTrail
CloudWatch security monitoring
compliance governance
Cost Note

This project uses billable AWS resources including:

NAT Gateway
Elastic IP
CloudWatch
GuardDuty
Security Hub
AWS Config

Destroy resources after testing:

terraform destroy
Future Improvements

Planned enhancements:

KMS encryption
multi-account AWS Organizations design
CI/CD pipeline integration
Jenkins deployment automation
EKS workload integration
WAF / ALB integration
centralized SIEM integration
Author

Built by Kolapo Omotehinse
Cloud Engineer | DevOps | AWS | Terraform | Cloud Security