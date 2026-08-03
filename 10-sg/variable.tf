variable "project_name" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "sg_names" {
    default = [
        # for databases
        "mongodb", "redis", "mysql", "rabbitmq",
        #  for backend
        # "catalogue", "user", "cart", "shipping", "payment",    ( no need bcz we into eks)
        # frontend 
        # "frontend",        ( no need bcz we into eks)
        # bastion  #sess -38 
        "bastion",
        # frontend load balancer  
        "ingress_alb",
        # Backend ALB       
        # "backend_alb",    ( no need bcz we into eks)
        "open_vpn",              
        "eks_control_plane",
        "eks_node"
    ]
}