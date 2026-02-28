# ☁️ AWS Resource Tracker & Automation Tool

A production-ready Bash script designed to automate the monitoring of AWS infrastructure. This tool helps DevOps engineers and System Administrators maintain cloud governance, optimize costs, and ensure security compliance by generating automated resource reports.

---

## 🚀 Features
- **Multi-Service Tracking:** Monitors EC2 instances, S3 buckets, Lambda functions, and IAM users.
- **Automated Reporting:** Scheduled via **Cron Jobs** for consistent weekly/daily auditing.
- **Multi-Channel Delivery:** - **Local Logging:** Appends detailed success/error logs to a local file.
  - **Email Alerts:** Sends formatted tables directly to your inbox using `ssmtp`.
  - **Cloud Backup:** Automatically syncs reports to an **AWS S3 Bucket** for long-term durability.
- **Optimized Performance:** Uses `JMESPath` (`--query`) to filter AWS CLI output at the source, reducing bandwidth and processing time.

---

## 🛠️ Architecture

1. **Linux Crontab** triggers the script at a scheduled interval (e.g., Saturday 9 AM).
2. **Bash Script** executes AWS CLI commands with specific data filtering.
3. **Data Processing:** Results are formatted into human-readable ASCII tables.
4. **Distribution:** The final report is simultaneously logged locally, emailed to the admin, and uploaded to S3.

---

## 📋 Prerequisites
- **AWS CLI** configured with appropriate IAM permissions (`ReadOnlyAccess`).
- **SSMTP** installed and configured with a Gmail App Password.
- **S3 Bucket** created for storing reports.

---

## ⚙️ Installation & Usage

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/pranav-z26/aws-resource-governance-bot.git](https://github.com/pranav-z26/aws-resource-governance-bot.git)
   cd aws-resource-governance-bot

2.Make the script executable:
Bash
chmod +x aws_resource_tracker.sh

3.Configure the S3 Bucket name inside the script:
Bash
S3_BUCKET="s3://your-bucket-name"

4.Run manually:
Bash
./aws_resource_tracker.sh

5.Automate with Cron:
Bash
# Runs every Saturday at 9 AM
00 09 * * 6 /home/ubuntu/aws_resource_tracker.sh >> /home/ubuntu/cron_log.txt
