variable "project_name" {
  description = "Unique resource-name prefix for this Piskel installation in the target Edge Space."
  type        = string
  default     = "piskel"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,50}[a-z0-9]$", var.project_name))
    error_message = "project_name must be 3-52 lowercase letters, numbers, or hyphens, starting with a letter and ending with a letter or number."
  }
}

variable "worker_manifest_url" {
  description = "Public HTTPS URL of the immutable WorkerBundle/1.0.0 JSON manifest (direct HTTP 200, zero redirects, identity encoding)."
  type        = string
  default     = "https://raw.githubusercontent.com/takos-inc/piskel/481341e39f19f21a17542dbf15200a371ff15fc0/deploy/takoform-edge-v1/artifacts/worker-manifest.json"
  nullable    = false

  validation {
    condition = (
      length(var.worker_manifest_url) <= 8192 &&
      can(regex("^https://[A-Za-z0-9][A-Za-z0-9.-]*\\.[A-Za-z0-9-]+(/[^?#[:space:]]*)?$", var.worker_manifest_url)) &&
      !can(regex("^https://[0-9]+(\\.[0-9]+){3}(/|$)", var.worker_manifest_url)) &&
      !can(regex("^https://[^/:?#]+\\.(localhost|local|internal|lan|home\\.arpa|test|invalid|example)(/|$)", lower(var.worker_manifest_url)))
    )
    error_message = "worker_manifest_url must be a public-DNS https URL with no port, credentials, query, or fragment."
  }
}

variable "worker_manifest_sha256" {
  description = "Lowercase 64-hex SHA-256 digest of the WorkerBundle/1.0.0 JSON manifest bytes."
  type        = string
  default     = "7d2b246042d4c2f20d1f2b51ae5e64d727f70bc6d474540dd93f4822a7c44c81"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-f]{64}$", var.worker_manifest_sha256))
    error_message = "worker_manifest_sha256 must be a 64-character lowercase hexadecimal SHA-256 digest."
  }
}

variable "assets_manifest_url" {
  description = "Public HTTPS URL of the immutable StaticAssetBundle/1.0.0 JSON manifest (direct HTTP 200, zero redirects, identity encoding)."
  type        = string
  default     = "https://raw.githubusercontent.com/takos-inc/piskel/481341e39f19f21a17542dbf15200a371ff15fc0/deploy/takoform-edge-v1/artifacts/assets-manifest.json"
  nullable    = false

  validation {
    condition = (
      length(var.assets_manifest_url) <= 8192 &&
      can(regex("^https://[A-Za-z0-9][A-Za-z0-9.-]*\\.[A-Za-z0-9-]+(/[^?#[:space:]]*)?$", var.assets_manifest_url)) &&
      !can(regex("^https://[0-9]+(\\.[0-9]+){3}(/|$)", var.assets_manifest_url)) &&
      !can(regex("^https://[^/:?#]+\\.(localhost|local|internal|lan|home\\.arpa|test|invalid|example)(/|$)", lower(var.assets_manifest_url)))
    )
    error_message = "assets_manifest_url must be a public-DNS https URL with no port, credentials, query, or fragment."
  }
}

variable "assets_manifest_sha256" {
  description = "Lowercase 64-hex SHA-256 digest of the StaticAssetBundle/1.0.0 JSON manifest bytes."
  type        = string
  default     = "1437de47640dc5b8600e131cadc3a4310a0ea6fcf9b867a818e93616f0ed2bcf"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-f]{64}$", var.assets_manifest_sha256))
    error_message = "assets_manifest_sha256 must be a 64-character lowercase hexadecimal SHA-256 digest."
  }
}
