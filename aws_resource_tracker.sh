#!/bin/bash

#######################################################################
# Author: Pranav Zagade | Full Stack Developer | Hyderabad Pune
# LinkedIn : https://www.linkedin.com/in/pranav-zagade/
# Live project site : http://pranavzagade.in/
# Date: 28-Feb-2026
# Version: v1.1
#
# Purpose: This script reports AWS resource usage (S3, EC2, Lambda, IAM)
# Distribution: Local Log, Email Alert, and S3 Backup.
#######################################################################

# Exit on error & pipefail for robustness
set -e
set -o pipefail

# ==========================================
# CONFIGURATION (Update these for your environment)
# ==========================================
OUTPUT_FILE="/home/ubuntu/resource_report.txt"
RECIPIENT="your-email@example.com"             
S3_BUCKET="s3://your-unique-bucket-name"        
# ==========================================

echo "----------------------------------------------------" | tee -a $OUTPUT_FILE
echo "AWS Resource Report Generated on: $(date)" | tee -a $OUTPUT_FILE
echo "----------------------------------------------------" | tee -a $OUTPUT_FILE

# List S3 Buckets
echo "Listing S3 Buckets:" | tee -a $OUTPUT_FILE
aws s3 ls | tee -a $OUTPUT_FILE
echo "" | tee -a $OUTPUT_FILE

# List EC2 Instances (ID and State)
echo "Listing EC2 Instances:" | tee -a $OUTPUT_FILE
aws ec2 describe-instances --query 'Reservations[*].Instances[*].[InstanceId,State.Name]' --output table | tee -a $OUTPUT_FILE
echo "" | tee -a $OUTPUT_FILE

# List Lambda Functions
echo "Listing Lambda Functions:" | tee -a $OUTPUT_FILE
aws lambda list-functions --query 'Functions[*].FunctionName' --output table | tee -a $OUTPUT_FILE
echo "" | tee -a $OUTPUT_FILE

# List IAM Users
echo "Listing IAM Users:" | tee -a $OUTPUT_FILE
aws iam list-users --query 'Users[*].UserName' --output table | tee -a $OUTPUT_FILE
echo "" | tee -a $OUTPUT_FILE

# Send Email
mail -s "AWS Resource Report - $(date +'%d-%m-%Y')" "$RECIPIENT" < "$OUTPUT_FILE"
echo "Email sent successfully to $RECIPIENT"

# Upload to S3
aws s3 cp "$OUTPUT_FILE" "$S3_BUCKET/report-$(date +%Y-%m-%d).txt"
echo "Report uploaded to S3: $S3_BUCKET"

echo "Automation Complete!"
