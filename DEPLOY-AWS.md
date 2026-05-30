# Deploying CineMatch to AWS

CineMatch is a single static file (`index.html`) with no backend, so the cheapest, simplest
host is **Amazon S3** for storage + **CloudFront** for HTTPS and a global CDN. Pennies/month.

There are two ways to do it: the **Console** (point-and-click) or the **CLI** (one command).

---

## Option A — AWS Console (no terminal)

### 1. Create the bucket
1. Open the **S3** console → **Create bucket**.
2. Name it something globally unique, e.g. `cinematch-yourname`.
3. Under **Block Public Access**, **uncheck** "Block all public access" (acknowledge the warning).
4. Create the bucket.

### 2. Upload the site
1. Open the bucket → **Upload** → add `index.html` → **Upload**.

### 3. Turn on static website hosting
1. Bucket → **Properties** → **Static website hosting** → **Edit** → **Enable**.
2. Index document: `index.html`. Save.

### 4. Make objects public (read-only)
Bucket → **Permissions** → **Bucket policy** → paste (replace the bucket name):

```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Sid": "PublicRead",
    "Effect": "Allow",
    "Principal": "*",
    "Action": "s3:GetObject",
    "Resource": "arn:aws:s3:::cinematch-yourname/*"
  }]
}
```

Your site is now live at the **bucket website endpoint** shown under Static website hosting
(e.g. `http://cinematch-yourname.s3-website-us-east-1.amazonaws.com`).

### 5. (Recommended) Add HTTPS + CDN with CloudFront
1. **CloudFront** console → **Create distribution**.
2. **Origin domain**: pick your S3 **website endpoint** (not the bucket REST endpoint).
3. **Viewer protocol policy**: *Redirect HTTP to HTTPS*.
4. **Default root object**: `index.html`.
5. Create. After ~5 min you get a `https://xxxx.cloudfront.net` URL with TLS + global caching.
6. (Optional) Add your own domain in **Alternate domain names** + an ACM certificate, then point
   your domain's DNS (Route 53 or any registrar) at the CloudFront distribution.

---

## Option B — AWS CLI (fastest)

Prereqs: install the AWS CLI and run `aws configure` once with an access key.

```bash
# 1. Pick a unique bucket name and region
BUCKET=cinematch-yourname
REGION=us-east-1

# 2. Create the bucket
aws s3 mb s3://$BUCKET --region $REGION

# 3. Allow public read (disable the account/bucket block first)
aws s3api put-public-access-block --bucket $BUCKET \
  --public-access-block-configuration "BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=false,RestrictPublicBuckets=false"

aws s3api put-bucket-policy --bucket $BUCKET --policy '{
  "Version":"2012-10-17",
  "Statement":[{"Sid":"PublicRead","Effect":"Allow","Principal":"*",
  "Action":"s3:GetObject","Resource":"arn:aws:s3:::'$BUCKET'/*"}]}'

# 4. Enable static website hosting
aws s3 website s3://$BUCKET --index-document index.html

# 5. Upload (re-run this any time you edit the app)
aws s3 cp index.html s3://$BUCKET/index.html --content-type text/html

echo "Live at: http://$BUCKET.s3-website-$REGION.amazonaws.com"
```

Use the included **`deploy.sh`** to do steps 2–5 in one go:

```bash
chmod +x deploy.sh
./deploy.sh cinematch-yourname us-east-1
```

---

## Even-simpler alternatives
If you don't need AWS specifically, the same single file drops onto **Netlify**, **Vercel**,
**Cloudflare Pages**, or **GitHub Pages** by just dragging the folder in — all free for static sites.

## Cost
S3 storage for one tiny HTML file + light traffic is typically **well under $1/month**.
CloudFront has a generous free tier. Set an AWS Budgets alert if you want peace of mind.

## Growing into a "real" ML backend later
CineMatch computes recommendations in the browser. If you later want server-side ML
(collaborative filtering over real user data, a larger dataset, etc.), the natural AWS path is:
an **API Gateway + Lambda** (or a small **Fargate** service) running the Python recommender,
with the model/data in **S3** and user ratings in **DynamoDB** — the static front end stays on
S3/CloudFront and just calls the API.
