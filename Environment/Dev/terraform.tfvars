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
  resource_group-1_devops = {
    name     = "rg1-devops"
    location = "central india"
    tag = {
      Environment = "Dev"
      Owner       = "Ramakrishna Reddy"
    }
  }

  # resource_group-2_devops = {
  #     name     = "rg2-devops"
  #     location = "central india"
  #     tag = {
  #       Environment = "Dev"
  #       Owner       = "Ramakrishna Reddy"
  #     }
  #   }
  resource_group-3_devops = {
    name     = "rg3-devops"
    location = "central india"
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


subnets = {
  subnet_1 = {
    name               = "snet-web-dev-01"
    address_prefixes   = ["10.0.1.0/24"]
    resource_group_key = "resource_group_1"
    vnet_key           = "vnet_1"
  }
  subnet_2 = {
    name               = "snet-app-dev-01"
    address_prefixes   = ["10.0.2.0/24"]
    resource_group_key = "resource_group_1"
    vnet_key           = "vnet_1"
  }
  subnet_3 = {
    name               = "snet-db-dev-01"
    address_prefixes   = ["10.0.3.0/24"]
    resource_group_key = "resource_group_1"
    vnet_key           = "vnet_1"
  }
  subnet_4 = {
    name               = "snet-mgmt-dev-01"
    address_prefixes   = ["10.0.4.0/24"]
    resource_group_key = "resource_group_1"
    vnet_key           = "vnet_1"
  }
}

storage_accounts = {
  storage_account_1 = {
    name                     = "stgsampledb01"
    location                 = "southindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    account_kind             = "StorageV2"
    resource_group_key       = "resource_group_1"
    tags = {
      Environment = "Dev"
      Owner       = "Ramakrishna Reddy"
    }
  }
  storage_account_2 = {
    name                     = "stgdevtfstate01"
    location                 = "southindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    account_kind             = "StorageV2"
    resource_group_key       = "resource_group_2"
    tags = {
      Environment = "Dev"
      Owner       = "Ramakrishna Reddy"
    }
  }
}

storage_containers = {
  tfstate_container = {
    name                = "tfstate"
    storage_account_key = "storage_account_2"
    # this is the key of the storage account "stgdevtfstate01" defined in the storage_accounts variable
    container_access_type = "private"
  }
}

