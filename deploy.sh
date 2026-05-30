#!/usr/bin/env bash
# Deploy CineMatch (index.html) to AWS S3 static website hosting.
# Usage: ./deploy.sh <bucket-name> [region]
# Prereqs: AWS CLI installed and `aws configure` already run.
set -euo pipefail

BUCKET="${1:?Usage: ./deploy.sh <bucket-name> [region]}"
REGION="${2:-us-east-1}"
FILE="index.html"

[ -f "$FILE" ] || { echo "❌ $FILE not found in current directory."; exit 1; }

echo "▶ Ensuring bucket s3://$BUCKET ($REGION) exists…"
if ! aws s3api head-bucket --bucket "$BUCKET" 2>/dev/null; then
  if [ "$REGION" = "us-east-1" ]; then
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION"
  else
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION" \
      --create-bucket-configuration LocationConstraint="$REGION"
  fi
fi

echo "▶ Allowing public read…"
aws s3api put-public-access-block --bucket "$BUCKET" \
  --public-access-block-configuration \
  "BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=false,RestrictPublicBuckets=false"

aws s3api put-bucket-policy --bucket "$BUCKET" --policy "{
  \"Version\":\"2012-10-17\",
  \"Statement\":[{\"Sid\":\"PublicRead\",\"Effect\":\"Allow\",\"Principal\":\"*\",
  \"Action\":\"s3:GetObject\",\"Resource\":\"arn:aws:s3:::$BUCKET/*\"}]}"

echo "▶ Enabling static website hosting…"
aws s3 website "s3://$BUCKET" --index-document index.html

echo "▶ Uploading $FILE…"
aws s3 cp "$FILE" "s3://$BUCKET/index.html" --content-type text/html

echo "✅ Live at: http://$BUCKET.s3-website-$REGION.amazonaws.com"
echo "   (Add CloudFront for HTTPS — see DEPLOY-AWS.md)"
