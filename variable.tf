variable "project" {
    type = string
    
}

variable "environment" {
    type = string 
}

variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
}

variable "vpc_tags" {
    type = map
    default = {}
}

variable "igw_tags" {
    type = map
    default = {}
}
#subnets...........................................................................
variable "public_subnet_cidr" {
    type = list
    default = ["10.0.1.0/24", "10.0.2.0/24"]
}
variable "public_subnet_tags" {
    default = {}
}

variable "private_subnet_cidr" {
    type = list
    default = ["10.0.11.0/24", "10.0.22.0/24"]
}
variable "private_subnet_tags" {
    default = {}
}

variable "database_subnet_cidr" {
    type = list
    default = ["10.0.21.0/24", "10.0.23.0/24"]
}
variable "database_subnet_tags" {
    default = {}
}

#route_tables--------------------------------------------------------------------------------------------
variable "public_route_table_tags" {
    default = {}
}
variable "private_route_table_tags" {
    default = {}
}
variable "database_route_table_tags" {
    default = {}
}
#eip --------------------------------------------------------------------
variable "eip_tags"{
    default = {}
}
#nat---------------------------------------------------------------------
variable "nat_tags"{
    default = {}
}
#-----------------------------------------------------
variable "vpc_peering_requeried"{
    default = false
    type = bool
}