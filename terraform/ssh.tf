resource "aws_key_pair" "deployer" {
  key_name   = "k8s-key"
  public_key = file("~/.ssh/id_rsa.pub")
}
