resource_group_name = "rg-capstone-dev"
location            = "swedencentral"
environment         = "dev"
owner               = "ayaanas"
costcentre          = "engineering"

hub_address_space = "10.0.0.0/16"

hub_subnets = {
  shared     = "10.0.1.0/24"
  firewall   = "10.0.2.0/26"
  management = "10.0.3.0/26"
}

spokes = {
  spoke1 = {
    address_space = "10.1.0.0/16"
    subnet_cidr   = "10.1.1.0/24"
    private_ip    = "10.1.1.4"
    vm_size       = "Standard_B2als_v2"
  }

  spoke2 = {
    address_space = "10.2.0.0/16"
    subnet_cidr   = "10.2.1.0/24"
    private_ip    = "10.2.1.4"
    vm_size       = "Standard_B2als_v2"
  }
}

admin_username = "azureuser"
ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDbwfEgZXMcZyKv2p3msOYPWunAWX3pWoMocSWwW++wcnxu//si7KNYxBgOhxZUVdgWZ6EA7lKQnCM1GVCqb5aP/tr52XeCDvrhYeR54cQseAOKnyoYU+l9iFFvRbB+r0NZQcOPS4H4vmeMcV42vz4EuegDn+JTRfplVW4mvJeC1udSnjXLbjBE3z/GEcRSx5WRSD43A1IK8QbIMk1xQegbZdUDreO9gPIlDPg0xT8dtneSvocOKyTdlz+CjfM2o/KIGbaPlhl3UApUheTeOa7uf2DKBwYypyeasYdWkMwm7nz0CpuyGWOufUeoTjdPlh1GD1SJX/RYVr+QwPw7k2dUUixPMcwtkVXlMDrzvkYJerfP9HJFVkaTtn9DnkEI4h169W+yVgROTnnn+8llzqjJLR7ikITxQdcFY/hw4q5CFtQH/VT4omKKB1Fz3nN1LaDbT4yMnp0EgOcBHZargFpx+eCUj7+PYfdyDlelm4wS9H+X4VRYuEu4DvGbiWoFExRjK6QpR0zwbAoV4xyWmGchBd/T3k65hBFfRqnTKP+fDFNPUEl1QyD89oc9s/KVkBXgGZVWRGgW7f02sA1rl26SGoP7ZQSNZP0QJmND1cud4UKpwFUzN/66whtTbm+uVhadNazxPo8HrfPrpKdq8ZzMYWxw0dR1VaPXHb8P5PzZaw== user@SandboxHost-639325068207318018"
