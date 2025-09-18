resource "aws_instance" "k8s_nodes" {
  count         = var.nodes_count
  ami           = "ami-0c55b159cbfafe1f0" # Ubuntu 20.04
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name = "k8s-node-${count.index}"
  }
}

resource "aws_instance" "db" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name = "k8s-db"
  }
}