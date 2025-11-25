#!/usr/bin/env bash
set -euo pipefail

OUTPUT="main.tf"
IMPORT="import.sh"

echo "# Auto-generated S3 Terraform resources" > "$OUTPUT"
echo "# Run 'terraform init' then './import.sh'" >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "#!/usr/bin/env bash" > "$IMPORT"
echo "set -euo pipefail" >> "$IMPORT"
echo "" >> "$IMPORT"

echo "Generating Terraform config and import commands..."

# Get all buckets
buckets=$(aws s3api list-buckets --query "Buckets[].Name" --output text | tr '\t' '\n')

for bucket in $buckets; do
  echo "Processing: $bucket"

  # Normalize bucket name to Terraform-safe resource name
  rn=$(echo "$bucket" | tr -c '[:alnum:]' '_')
  [[ "$rn" =~ ^[0-9] ]] && rn="b_$rn"

  echo "" >> "$OUTPUT"
  echo "########################################" >> "$OUTPUT"
  echo "# Bucket: $bucket" >> "$OUTPUT"
  echo "########################################" >> "$OUTPUT"

  # -------------------------
  # Bucket resource
  # -------------------------
  echo "resource \"aws_s3_bucket\" \"$rn\" {" >> "$OUTPUT"
  echo "  bucket = \"$bucket\"" >> "$OUTPUT"
  echo "  lifecycle { ignore_changes = [tags] }" >> "$OUTPUT"
  echo "}" >> "$OUTPUT"
  echo "" >> "$OUTPUT"

  echo "terraform import aws_s3_bucket.$rn $bucket" >> "$IMPORT"


  # -------------------------
  # Versioning
  # -------------------------
  versioning_status=$(aws s3api get-bucket-versioning --bucket "$bucket" --query "Status" --output text 2>/dev/null || true)

  if [[ "$versioning_status" == "Enabled" || "$versioning_status" == "Suspended" ]]; then
    echo "resource \"aws_s3_bucket_versioning\" \"$rn\" {" >> "$OUTPUT"
    echo "  bucket = \"$bucket\"" >> "$OUTPUT"
    echo "  versioning_configuration {" >> "$OUTPUT"
    echo "    status = \"$versioning_status\"" >> "$OUTPUT"
    echo "  }" >> "$OUTPUT"
    echo "  lifecycle { ignore_changes = [versioning_configuration] }" >> "$OUTPUT"
    echo "}" >> "$OUTPUT"
    echo "" >> "$OUTPUT"

    echo "terraform import aws_s3_bucket_versioning.$rn $bucket" >> "$IMPORT"
  fi


  # -------------------------
  # Encryption
  # -------------------------
  if aws s3api get-bucket-encryption --bucket "$bucket" >/dev/null 2>&1; then
    algo=$(aws s3api get-bucket-encryption --bucket "$bucket" \
         --query "ServerSideEncryptionConfiguration.Rules[0].ApplyServerSideEncryptionByDefault.SSEAlgorithm" \
         --output text)

    kms_key=$(aws s3api get-bucket-encryption --bucket "$bucket" \
         --query "ServerSideEncryptionConfiguration.Rules[0].ApplyServerSideEncryptionByDefault.KMSMasterKeyID" \
         --output text)

    echo "resource \"aws_s3_bucket_server_side_encryption_configuration\" \"$rn\" {" >> "$OUTPUT"
    echo "  bucket = \"$bucket\"" >> "$OUTPUT"
    echo "  rule {" >> "$OUTPUT"
    echo "    apply_server_side_encryption_by_default {" >> "$OUTPUT"
    echo "      sse_algorithm = \"$algo\"" >> "$OUTPUT"

    if [[ "$kms_key" != "None" ]]; then
      echo "      kms_master_key_id = \"$kms_key\"" >> "$OUTPUT"
    fi

    echo "    }" >> "$OUTPUT"
    echo "  }" >> "$OUTPUT"
    echo "  lifecycle { ignore_changes = [rule] }" >> "$OUTPUT"
    echo "}" >> "$OUTPUT"
    echo "" >> "$OUTPUT"

    echo "terraform import aws_s3_bucket_server_side_encryption_configuration.$rn $bucket" >> "$IMPORT"
  fi


  # -------------------------
  # Public access block
  # -------------------------
  if aws s3api get-public-access-block --bucket "$bucket" >/dev/null 2>&1; then
    pab=$(aws s3api get-public-access-block --bucket "$bucket" \
      --query "PublicAccessBlockConfiguration" --output json)

    block_public_acls=$(echo $pab | jq -r ".BlockPublicAcls")
    ignore_public_acls=$(echo $pab | jq -r ".IgnorePublicAcls")
    block_public_policy=$(echo $pab | jq -r ".BlockPublicPolicy")
    restrict_public_buckets=$(echo $pab | jq -r ".RestrictPublicBuckets")

    echo "resource \"aws_s3_bucket_public_access_block\" \"$rn\" {" >> "$OUTPUT"
    echo "  bucket                  = \"$bucket\"" >> "$OUTPUT"
    echo "  block_public_acls       = $block_public_acls" >> "$OUTPUT"
    echo "  ignore_public_acls      = $ignore_public_acls" >> "$OUTPUT"
    echo "  block_public_policy     = $block_public_policy" >> "$OUTPUT"
    echo "  restrict_public_buckets = $restrict_public_buckets" >> "$OUTPUT"
    echo "  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }" >> "$OUTPUT"
    echo "}" >> "$OUTPUT"
    echo "" >> "$OUTPUT"

    echo "terraform import aws_s3_bucket_public_access_block.$rn $bucket" >> "$IMPORT"
  fi

done

echo "echo \"All imports complete!\"" >> "$IMPORT"

echo "Done!"
