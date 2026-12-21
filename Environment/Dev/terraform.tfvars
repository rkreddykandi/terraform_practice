subscription_id = "e9fedd43-1f86-48d9-ba08-ac7d909f56d4"

resource_group_name = {
  resource_group_1 = {
    name     = "rg1"
    location = "central india"
    tag = {
      Environment = "Dev"
      Owner       = "Ramakrishna Reddy"
    }
  }
  resource_group_2 = {
    name     = "rg2"
    location = "central india"
    tag = {
      Environment = "Dev"
      Owner       = "Ramakrishna Reddy"
    }
  }
  manual_rg = {
    name     = "rg_created_manually_Dev"
    location = "southindia"
    tag = {
      Environment = "Dev"
      Owner       = "Ramakrishna Reddy"
    }
  }
}

vnets = {
  vnet_1 = {
    name               = "vnet-dev-01"
    location           = "southindia"
    address_space      = ["10.0.0.0/16"]
    resource_group_key = "resource_group_1"
    tags = {
      Environment = "Dev"
      Owner       = "Ramakrishna Reddy"
    }
  }
}
