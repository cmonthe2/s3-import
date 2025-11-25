# Auto-generated S3 Terraform resources
# Run 'terraform init' then './import.sh'


########################################
# Bucket: alldeny
########################################
resource "aws_s3_bucket" "alldeny_" {
  bucket = "alldeny"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_versioning" "alldeny_" {
  bucket = "alldeny"
  versioning_configuration {
    status = "Enabled"
  }
  lifecycle { ignore_changes = [versioning_configuration] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "alldeny_" {
  bucket = "alldeny"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "alldeny_" {
  bucket                  = "alldeny"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: brical
########################################
resource "aws_s3_bucket" "brical_" {
  bucket = "brical"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_versioning" "brical_" {
  bucket = "brical"
  versioning_configuration {
    status = "Suspended"
  }
  lifecycle { ignore_changes = [versioning_configuration] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "brical_" {
  bucket = "brical"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "brical_" {
  bucket                  = "brical"
  block_public_acls       = false
  ignore_public_acls      = false
  block_public_policy     = false
  restrict_public_buckets = false
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: brical1
########################################
resource "aws_s3_bucket" "brical1_" {
  bucket = "brical1"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "brical1_" {
  bucket = "brical1"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: brical1224
########################################
resource "aws_s3_bucket" "brical1224_" {
  bucket = "brical1224"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "brical1224_" {
  bucket = "brical1224"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "brical1224_" {
  bucket                  = "brical1224"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: brijercamngue-devops-roadmap-bucket
########################################
resource "aws_s3_bucket" "brijercamngue_devops_roadmap_bucket_" {
  bucket = "brijercamngue-devops-roadmap-bucket"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "brijercamngue_devops_roadmap_bucket_" {
  bucket = "brijercamngue-devops-roadmap-bucket"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "brijercamngue_devops_roadmap_bucket_" {
  bucket                  = "brijercamngue-devops-roadmap-bucket"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: brijercamngue-devops-roadmap-bucket-test2
########################################
resource "aws_s3_bucket" "brijercamngue_devops_roadmap_bucket_test2_" {
  bucket = "brijercamngue-devops-roadmap-bucket-test2"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "brijercamngue_devops_roadmap_bucket_test2_" {
  bucket = "brijercamngue-devops-roadmap-bucket-test2"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "brijercamngue_devops_roadmap_bucket_test2_" {
  bucket                  = "brijercamngue-devops-roadmap-bucket-test2"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: brijercamngue-devops-roadmap-bucket-test3
########################################
resource "aws_s3_bucket" "brijercamngue_devops_roadmap_bucket_test3_" {
  bucket = "brijercamngue-devops-roadmap-bucket-test3"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "brijercamngue_devops_roadmap_bucket_test3_" {
  bucket = "brijercamngue-devops-roadmap-bucket-test3"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "brijercamngue_devops_roadmap_bucket_test3_" {
  bucket                  = "brijercamngue-devops-roadmap-bucket-test3"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: cameron5000-s3-bucket
########################################
resource "aws_s3_bucket" "cameron5000_s3_bucket_" {
  bucket = "cameron5000-s3-bucket"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_versioning" "cameron5000_s3_bucket_" {
  bucket = "cameron5000-s3-bucket"
  versioning_configuration {
    status = "Enabled"
  }
  lifecycle { ignore_changes = [versioning_configuration] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cameron5000_s3_bucket_" {
  bucket = "cameron5000-s3-bucket"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "cameron5000_s3_bucket_" {
  bucket                  = "cameron5000-s3-bucket"
  block_public_acls       = false
  ignore_public_acls      = false
  block_public_policy     = false
  restrict_public_buckets = false
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: cf-templates-8amkqrb3uwh8-us-east-1
########################################
resource "aws_s3_bucket" "cf_templates_8amkqrb3uwh8_us_east_1_" {
  bucket = "cf-templates-8amkqrb3uwh8-us-east-1"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cf_templates_8amkqrb3uwh8_us_east_1_" {
  bucket = "cf-templates-8amkqrb3uwh8-us-east-1"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: ddddd-fffgg-gggg
########################################
resource "aws_s3_bucket" "ddddd_fffgg_gggg_" {
  bucket = "ddddd-fffgg-gggg"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "ddddd_fffgg_gggg_" {
  bucket = "ddddd-fffgg-gggg"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: devopmaven
########################################
resource "aws_s3_bucket" "devopmaven_" {
  bucket = "devopmaven"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "devopmaven_" {
  bucket = "devopmaven"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: dynamicsite2cm
########################################
resource "aws_s3_bucket" "dynamicsite2cm_" {
  bucket = "dynamicsite2cm"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "dynamicsite2cm_" {
  bucket = "dynamicsite2cm"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "dynamicsite2cm_" {
  bucket                  = "dynamicsite2cm"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: dynamicwebappcm
########################################
resource "aws_s3_bucket" "dynamicwebappcm_" {
  bucket = "dynamicwebappcm"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "dynamicwebappcm_" {
  bucket = "dynamicwebappcm"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "dynamicwebappcm_" {
  bucket                  = "dynamicwebappcm"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: elasticbeanstalk-us-east-1-204469479814
########################################
resource "aws_s3_bucket" "elasticbeanstalk_us_east_1_204469479814_" {
  bucket = "elasticbeanstalk-us-east-1-204469479814"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "elasticbeanstalk_us_east_1_204469479814_" {
  bucket = "elasticbeanstalk-us-east-1-204469479814"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: genemonthe88
########################################
resource "aws_s3_bucket" "genemonthe88_" {
  bucket = "genemonthe88"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "genemonthe88_" {
  bucket = "genemonthe88"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "genemonthe88_" {
  bucket                  = "genemonthe88"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: levisnick
########################################
resource "aws_s3_bucket" "levisnick_" {
  bucket = "levisnick"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "levisnick_" {
  bucket = "levisnick"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: moitoinous
########################################
resource "aws_s3_bucket" "moitoinous_" {
  bucket = "moitoinous"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "moitoinous_" {
  bucket = "moitoinous"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: monthe-ngaleu-cameron
########################################
resource "aws_s3_bucket" "monthe_ngaleu_cameron_" {
  bucket = "monthe-ngaleu-cameron"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "monthe_ngaleu_cameron_" {
  bucket = "monthe-ngaleu-cameron"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: my-website2
########################################
resource "aws_s3_bucket" "my_website2_" {
  bucket = "my-website2"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "my_website2_" {
  bucket = "my-website2"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}


########################################
# Bucket: my3tierwebapp56667
########################################
resource "aws_s3_bucket" "my3tierwebapp56667_" {
  bucket = "my3tierwebapp56667"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "my3tierwebapp56667_" {
  bucket = "my3tierwebapp56667"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "my3tierwebapp56667_" {
  bucket                  = "my3tierwebapp56667"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: new-website100
########################################
resource "aws_s3_bucket" "new_website100_" {
  bucket = "new-website100"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "new_website100_" {
  bucket = "new-website100"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "new_website100_" {
  bucket                  = "new-website100"
  block_public_acls       = false
  ignore_public_acls      = false
  block_public_policy     = false
  restrict_public_buckets = false
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: newsitecm
########################################
resource "aws_s3_bucket" "newsitecm_" {
  bucket = "newsitecm"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "newsitecm_" {
  bucket = "newsitecm"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "newsitecm_" {
  bucket                  = "newsitecm"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: paul999
########################################
resource "aws_s3_bucket" "paul999_" {
  bucket = "paul999"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_versioning" "paul999_" {
  bucket = "paul999"
  versioning_configuration {
    status = "Enabled"
  }
  lifecycle { ignore_changes = [versioning_configuration] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "paul999_" {
  bucket = "paul999"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "paul999_" {
  bucket                  = "paul999"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: sitedatacm
########################################
resource "aws_s3_bucket" "sitedatacm_" {
  bucket = "sitedatacm"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "sitedatacm_" {
  bucket = "sitedatacm"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "sitedatacm_" {
  bucket                  = "sitedatacm"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: swalife
########################################
resource "aws_s3_bucket" "swalife_" {
  bucket = "swalife"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "swalife_" {
  bucket = "swalife"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "swalife_" {
  bucket                  = "swalife"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: swalifemonthe
########################################
resource "aws_s3_bucket" "swalifemonthe_" {
  bucket = "swalifemonthe"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "swalifemonthe_" {
  bucket = "swalifemonthe"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "swalifemonthe_" {
  bucket                  = "swalifemonthe"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: testing8080
########################################
resource "aws_s3_bucket" "testing8080_" {
  bucket = "testing8080"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_versioning" "testing8080_" {
  bucket = "testing8080"
  versioning_configuration {
    status = "Enabled"
  }
  lifecycle { ignore_changes = [versioning_configuration] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "testing8080_" {
  bucket = "testing8080"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "testing8080_" {
  bucket                  = "testing8080"
  block_public_acls       = false
  ignore_public_acls      = false
  block_public_policy     = false
  restrict_public_buckets = false
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}


########################################
# Bucket: tfstate-cif0ip
########################################
resource "aws_s3_bucket" "tfstate_cif0ip_" {
  bucket = "tfstate-cif0ip"
  lifecycle { ignore_changes = [tags] }
}

resource "aws_s3_bucket_versioning" "tfstate_cif0ip_" {
  bucket = "tfstate-cif0ip"
  versioning_configuration {
    status = "Enabled"
  }
  lifecycle { ignore_changes = [versioning_configuration] }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "tfstate_cif0ip_" {
  bucket = "tfstate-cif0ip"
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
  lifecycle { ignore_changes = [rule] }
}

resource "aws_s3_bucket_public_access_block" "tfstate_cif0ip_" {
  bucket                  = "tfstate-cif0ip"
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
  lifecycle { ignore_changes = [block_public_acls, ignore_public_acls, block_public_policy, restrict_public_buckets] }
}

