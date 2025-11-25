# Import an existing S3 bucket into Terraform

Prerequisites:
- Terraform initialized (terraform init)
- AWS provider configured with credentials/region
- IAM permissions to read the bucket and its settings

Minimal workflow:
1. Add a minimal resource block to your .tf file (name must match the one you will import):
```hcl
provider "aws" {
    region = "us-east-1"
}

resource "aws_s3_bucket" "my_bucket" {
    bucket = "my-bucket-name"
    # keep minimal before import
}
```
2. Run:
- terraform init
- terraform import aws_s3_bucket.my_bucket my-bucket-name

3. Inspect state and adjust config:
- terraform state show aws_s3_bucket.my_bucket
- Run terraform plan and update the .tf resource to reflect actual bucket settings (versioning, encryption, tags, ACLs, website, etc.)

Common related resources you may need to import separately:
- Bucket policy: terraform import aws_s3_bucket_policy.policy my-bucket-name
- Public access block: terraform import aws_s3_bucket_public_access_block.pab my-bucket-name
- Replication: terraform import aws_s3_bucket_replication.repl my-bucket-name
- Objects (if managing): terraform import aws_s3_bucket_object.obj my-bucket-name/path/to/object

Notes:
- Some attributes are computed or managed separately; import will only map state — update your .tf to match actual configuration to avoid accidental changes.
- Use terraform plan after imports to verify differences before apply.
- Ensure provider version and AWS permissions are sufficient.

