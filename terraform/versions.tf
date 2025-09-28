terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Default provider (London)
provider "aws" {
  region  = "eu-west-2"    # make region explicit; don't rely on CLI
  # profile = "default"     # optional: set if you want to be explicit
}

# CloudFront/ACM must use us-east-1
provider "aws" {
  alias   = "us_east_1"     # keep this alias if resources use provider = aws.us_east_1
  region  = "us-east-1"     # hyphens, not underscores
  # profile = "default"
}
