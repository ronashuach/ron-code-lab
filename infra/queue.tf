# Intentionally misconfigured lab Terraform. Never applied.
resource "aws_security_group" "draft_open" {
  name = "ron-code-lab-draft"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
