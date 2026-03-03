#!/bin/bash
######################
# Author: Jerome S. Cruz
# Date: 3rd March 2026
# Version: v2
# AWS Resource Tracker
######################

set -x

OUTPUT_FILE="resourcetracker"
echo "Report generated at: $(date)" > $OUTPUT_FILE

# List S3 buckets
echo "S3 Buckets:" >> $OUTPUT_FILE
aws s3 ls >> $OUTPUT_FILE

# List EC2 Instance IDs
echo "EC2 Instances:" >> $OUTPUT_FILE
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId' >> $OUTPUT_FILE

# List Lambda Functions
echo "Lambda Functions:" >> $OUTPUT_FILE
aws lambda list-functions | jq '.Functions[].FunctionName' >> $OUTPUT_FILE

# List IAM Users
echo "IAM Users:" >> $OUTPUT_FILE
aws iam list-users | jq '.Users[].UserName' >> $OUTPUT_FILE

echo "Report saved to $OUTPUT_FILE"

