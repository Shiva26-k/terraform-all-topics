provider "google" {
    project = var.project_id
    region = var.region
}


variable "db-instance" {
    type = string
    default = "i27-db-vm"
  
}

variable "db_user" {
    type = string
    default = "Shiva"
  
}

variable "db_password" {
    type = string
    description = "database user passwd"
    sensitive = true
  
}
##cloud sql instance
### db instance 
resource "google_sql_database_instance" "sql_tf_instance" {
    name = var.db-instance
    database_version = "MYSQL_8_0"
    region = var.region
    settings {
      tier = "db-f1-micro"

      ip_configuration {
        ipv4_enabled = true
        authorized_networks {
          name = "allow-public-ip"
          value = "0.0.0.0/0"
        }
      }
    }
    deletion_protection = false
}


resource "google_sql_user" "i27_user_tf" {
    instance = google_sql_database_instance.sql_tf_instance.name
    name = var.db_user
    password = var.db_password
  
} 