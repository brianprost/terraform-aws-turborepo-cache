# Turborepo Remote Cache - AWS Terraform Module

Self-hosted Turborepo remote cache using AWS Lambda and S3, powered by [ducktors/turborepo-remote-cache](https://github.com/ducktors/turborepo-remote-cache).

## Architecture

```
┌─────────────────┐      ┌──────────────────┐      ┌─────────────────┐
│   Turborepo     │ ──── │  Lambda Function │ ──── │    S3 Bucket    │
│   (CI/Local)    │      │  (Function URL)  │      │  (Artifacts)    │
└─────────────────┘      └──────────────────┘      └─────────────────┘
```

## Features

- This just extends the features of [ducktors/turborepo-remote-cache](https://github.com/ducktors/turborepo-remote-cache).
- But it gives you an easy way to deploy it on AWS with Terraform.

## Prerequisites

- [OpenTofu](https://opentofu.org) or [Terraform](https://www.terraform.io/downloads)
- [AWS CLI](https://aws.amazon.com/cli/)
- [Node.js](https://nodejs.org/) `>= 22` or [Bun](https://bun.sh/)

## Quick Start

### 1. Generate a secure token

```bash
openssl rand -hex 32
```

Save this token - you'll need it for both Terraform and your Turborepo config.

### 2. Configure variables

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars`:

```hcl
project_name = "the-figgis-agency-turbo-cache"
aws_region   = "us-east-1"
turbo_token  = "your-generated-token-here"
```

### 3. Build Lambda dependencies

> Alternatively you can swap `npm` for `pnpm` or `bun`, but make sure to update the `package_manager` variable in `terraform.tfvars` accordingly.

```bash
cd lambda
npm install
cd ..
```

### 4. Deploy infrastructure

```bash
tofu init
tofu plan
tofu apply
```

### 5. Note the outputs

After deployment, Terraform will output:

- `api_url`: Your cache server URL
- `turbo_config`: JSON to add to `.turbo/config.json`
- `environment_variables`: Env vars for your CI/local setup

## Configure Turborepo

### Option A: Environment variables (recommended for CI)

```bash
export TURBO_API="https://xxxxx.lambda-url.us-east-1.on.aws"
export TURBO_TEAM="team_the-figgis-agency-turbo-cache"
export TURBO_TOKEN="your-generated-token-here"
```

### Option B: Config file (for local development)

Create `.turbo/config.json` in your repo root:

```json
{
  "apiurl": "https://xxxxx.lambda-url.us-east-1.on.aws"
}
```

Then set environment variables:

```bash
export TURBO_TEAM="team_the-figgis-agency-turbo-cache"
export TURBO_TOKEN="your-generated-token-here"
```

## GitHub Actions Example

```yaml
name: Build

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    env:
      TURBO_API: ${{ secrets.TURBO_API }}
      TURBO_TEAM: ${{ secrets.TURBO_TEAM }}
      TURBO_TOKEN: ${{ secrets.TURBO_TOKEN }}
    
    steps:
      - uses: actions/checkout@v4
      
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
      
      - run: npm ci
      - run: npx turbo build
```

Add these secrets to your GitHub repository:

- `TURBO_API`: The Lambda function URL
- `TURBO_TEAM`: `team_the-figgis-agency-turbo-cache`
- `TURBO_TOKEN`: Your generated token

## Verify It's Working

```bash
# Run a build
npx turbo build

# Clear local cache
rm -rf node_modules/.cache/turbo
rm -rf .turbo

# Run again - should show ">>> FULL TURBO" for cached tasks
npx turbo build
```

## Troubleshooting

### "Unauthorized" errors

- Verify `TURBO_TOKEN` matches between Lambda env vars and client
- Check that `TURBO_TEAM` starts with `team_`

### Slow cache uploads

- Increase `lambda_memory_size`

### Cache misses when expected hits

- Check S3 lifecycle rules aren't expiring too soon
- Verify same `TURBO_TEAM` across all clients

## License

MIT
