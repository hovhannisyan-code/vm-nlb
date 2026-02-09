resource "yandex_storage_bucket" "test_bucket" {
  bucket = "gor-07-03-2026"
}

resource "yandex_storage_object" "test_object" {
  bucket       = yandex_storage_bucket.test_bucket.bucket
  key          = "image.png"
  acl          = "public-read"
  source       = "./images/image.png"
  content_type = "image/png"
}

locals {
  image_url = "https://storage.yandexcloud.net/${yandex_storage_bucket.test_bucket.bucket}/${yandex_storage_object.test_object.key}"
}
