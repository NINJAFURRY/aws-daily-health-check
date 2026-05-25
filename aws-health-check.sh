#!/bin/bash

##########################
# Author: Ninja_Furrry
# Date: 25-06-2026
# Purpose: To hunt down unwanted resouce
#########################

#set -x

# listing all the instances on the us-east-1 region
echo "It will list all the instances present in the us-east-1 region"
aws ec2 describe-instances | jq -r '.Reservations[].Instances[].InstanceId'

# listing all the users on the us-east-1 region
echo "List all the users in us-east-1 region"
aws iam list-users | jq -r '.Users[].UserName'

# lising all the users on the us-east-1 region
echo "List all the s3 present on the us-east-1 region"
aws s3 ls

# listing all the lambda functions on the region us-east-1
echo "List all the lambda function present in the us-east-1"
aws lambda list-functions | jq -r '.Functions[]'
