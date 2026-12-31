# Interview notes — Week 01

Use these talking points when a recruiter or hiring manager asks about this project.

## The 30-second explanation

"I built AWS infrastructure with Terraform: a VPC with public and private subnets across two Availability Zones, a small EC2 web server, and an encrypted, versioned S3 bucket. Every change is validated automatically in GitHub Actions with format, validate, and lint checks before anything is applied."

## Questions you should be ready for

**Why public and private subnets?**
Public subnets host things that must face the internet, like a web server or load balancer. Private subnets host things that should not, like databases. Separating them limits the blast radius if one component is compromised.

**Why no NAT Gateway?**
Cost. A NAT Gateway costs money every hour. For this small project nothing in the private subnets needs outbound internet yet, so I left it out and documented it as a next step.

**How do you avoid committing secrets?**
No credentials in code. Locally I use AWS CLI profiles; in CI I only run validation that needs no AWS credentials. Real deployments would use OIDC federation from GitHub Actions to AWS instead of long-lived access keys.

**What is Terraform state and why does it matter?**
State maps my code to real resources. For a team I would store it remotely in S3 with DynamoDB locking so two people cannot apply at the same time and corrupt it.

**How would you make this production-ready?**
Remote state with locking, an Application Load Balancer, HTTPS with ACM, Auto Scaling, CloudWatch alarms, and separate dev/prod environments with different AWS accounts.
