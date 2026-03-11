terraform {
  # Terraform本体のバージョン指定
  required_version = ">= 1.5.0"

  # 使用するプロバイダー（今回はローカル操作用）のバージョン指定
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# ローカルファイルを作成するリソース
resource "local_file" "hello_ci" {
  content  = "Hello, Terraform on GitHub Actions!"
  filename = "${path.module}/hello_output.txt"
}