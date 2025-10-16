# MyApp — Deployment Steps (overview)


## 1) Frontend (S3 + CloudFront)
- Create an S3 bucket (e.g. myapp-frontend-<yourname>), upload `index.html` and `style.css`.
- Enable static website hosting or set correct bucket policy and object ACLs for public read (for demo).
- Create a CloudFront distribution with the S3 bucket as origin.


## 2) Database (RDS)
- Create an RDS MySQL (Single-AZ, Free Tier eligible) with username `admin` and secure password.
- After creation, note the endpoint and set security group to allow access from EC2 security group (or specific IP) on port 3306.
- Run `db/schema.sql` using a MySQL client to create the DB and seed data.


## 3) Backend (EC2 + ALB)
- Create a security group for EC2 (allow HTTP/HTTPS from ALB and SSH from your IP).
- Launch two EC2 instances (for demo) using Amazon Linux 2.
- Use the `backend` files: `package.json`, `app.js`. You can either copy these files to the instances or host them in a git repo and `git clone` in user-data.
- Run `npm install` and start the app. Use the provided `user-data.sh` or create a systemd service.
- Create a Target Group (HTTP 80/3000) and register both EC2 instances.
- Create an Application Load Balancer and attach the target group. ALB should be public.


## 4) Route53 (Optional)
- Create a hosted zone and map your domain to CloudFront (for frontend) and an A record (alias) to the ALB for backend/domain subpath.


## 5) Test
- Open CloudFront URL → should serve `index.html`.
- Click "Call backend" (edit `index.html` to point to ALB URL) → ALB should forward to one of the EC2 instances and return DB content from RDS.


## 6) Monitoring
- Create CloudWatch alarms for EC2 CPU and RDS free storage.


---