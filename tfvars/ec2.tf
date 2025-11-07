resource "aws_instance" "terraform" {
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_all_tf.id]
  tags = merge( 
     local.common_tags,
     {Name = "${local.common_name}-tfvars-multi-env"}
  )
}


resource "aws_security_group" "allow_all_tf" {
  name        = "${local.common_name}-tfvars-multi-env"

  ingress {
    from_port        = var.ingress_from_port
    to_port          = var.ingress_to_port
    protocol         = var.protocal
    cidr_blocks      = var.cidr
  }

  egress {
    from_port        = var.egress_from_port
    to_port          = var.egress_to_port
    protocol         = var.protocal
    cidr_blocks      = var.cidr
  }

  tags = merge( 
     local.common_tags,
     {Name = "${local.common_name}-tfvars-multi-env"}
  )
}