# Intentionally misconfigured lab Terraform. Never applied.
resource "aws_s3_bucket" "lab" {
  bucket = "ron-code-lab-example"
}

resource "aws_s3_bucket_public_access_block" "lab" {
  bucket                  = aws_s3_bucket.lab.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_security_group" "open" {
  name = "ron-code-lab-open"
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_instance" "lab" {
  identifier          = "ron-code-lab-db"
  engine              = "mysql"
  instance_class      = "db.t3.micro"
  allocated_storage   = 20
  username            = "labuser"
  publicly_accessible = true
  storage_encrypted   = false
  skip_final_snapshot = true
}
