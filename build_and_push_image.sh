#!/bin/bash

# Set your variables here
AWS_ACCOUNT_ID="<your-account-id>"
AWS_REGION="<your-aws-region>"
ECR_REPO_NAME="oisin-test-2025-12"
IMAGE_NAME="oisin-test-2025-12"
IMAGE_TAG="latest"

# Full image name
FULL_IMAGE_NAME="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO_NAME}:${IMAGE_TAG}"

echo "Building Docker image..."
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} -f Dockerfile .

echo "Tagging Docker image for ECR..."
docker tag ${IMAGE_NAME}:${IMAGE_TAG} ${FULL_IMAGE_NAME}

echo "Logging in to ECR..."
aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

# Create the repository if it doesn't exist
echo "Ensuring ECR repository exists..."
aws ecr describe-repositories --repository-names ${ECR_REPO_NAME} --region ${AWS_REGION} || \
    aws ecr create-repository --repository-name ${ECR_REPO_NAME} --region ${AWS_REGION}

echo "Pushing image to ECR..."
docker push ${FULL_IMAGE_NAME}

echo "Successfully built and pushed image to ECR: ${FULL_IMAGE_NAME}"
echo "You can now update your SageMaker domain manually through the management console."