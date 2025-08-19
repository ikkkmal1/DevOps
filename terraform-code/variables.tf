// variables.tf
// Defines all inputs for this project

variable "vsphere_user" {
  description = "VMware vSphere username"
  type        = string
}

variable "vsphere_password" {
  description = "VMware vSphere password"
  type        = string
  sensitive   = true
}

variable "vsphere_server" {
  description = "VMware vSphere server IP or hostname"
  type        = string
}

variable "datacenter_name" {
  description = "Name of the vSphere datacenter"
  type        = string
}

variable "datastore_name" {
  description = "Name of the vSphere datastore"
  type        = string
}

variable "network_name" {
  description = "Name of the network (e.g., Host-only)"
  type        = string
}

variable "ubuntu_template" {
  description = "Name of the Ubuntu VM template"
  type        = string
}
