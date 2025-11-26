output "instance_files" {
  value = [for i in range(var.instance_count) : "${path.module}/instance-${i+1}.txt"]
}

output "inventory_file" {
  value = "${path.module}/inventory.txt"
}
