// main.tf
// Creates a web server VM and a db server VM on VMware

terraform {
  required_providers {
    vsphere = {
      source  = "hashicorp/vsphere"
      version = ">= 2.0"
    }
  }
}

provider "vsphere" {
  user                 = var.vsphere_user          // from variables.tf
  password             = var.vsphere_password
  vsphere_server       = var.vsphere_server
  allow_unverified_ssl = true
}

// Get datacenter details
data "vsphere_datacenter" "dc" {
  name = var.datacenter_name
}

// Get datastore details
data "vsphere_datastore" "datastore" {
  name          = var.datastore_name
  datacenter_id = data.vsphere_datacenter.dc.id
}

// Get network details
data "vsphere_network" "network" {
  name          = var.network_name
  datacenter_id = data.vsphere_datacenter.dc.id
}

// Get VM template (Ubuntu)
data "vsphere_virtual_machine" "template" {
  name          = var.ubuntu_template
  datacenter_id = data.vsphere_datacenter.dc.id
}

// Web server VM
resource "vsphere_virtual_machine" "web_server" {
  name             = "web-server"
  resource_pool_id = data.vsphere_datacenter.dc.hosts[0].resource_pool_id
  datastore_id     = data.vsphere_datastore.datastore.id

  num_cpus = 2
  memory   = 2048
  guest_id = data.vsphere_virtual_machine.template.guest_id

  network_interface {
    network_id   = data.vsphere_network.network.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }

  disk {
    label = "disk0"
    size  = data.vsphere_virtual_machine.template.disks[0].size
  }

  clone {
    template_uuid = data.vsphere_virtual_machine.template.id
  }
}

// Database server VM
resource "vsphere_virtual_machine" "db_server" {
  name             = "db-server"
  resource_pool_id = data.vsphere_datacenter.dc.hosts[0].resource_pool_id
  datastore_id     = data.vsphere_datastore.datastore.id

  num_cpus = 2
  memory   = 2048
  guest_id = data.vsphere_virtual_machine.template.guest_id

  network_interface {
    network_id   = data.vsphere_network.network.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }

  disk {
    label = "disk0"
    size  = data.vsphere_virtual_machine.template.disks[0].size
  }

  clone {
    template_uuid = data.vsphere_virtual_machine.template.id
  }
}
