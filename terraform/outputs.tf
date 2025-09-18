output "nodes_ips" {
  value = aws_instance.k8s_nodes.*.public_ip
}

output "db_ip" {
  value = aws_instance.db.public_ip
}