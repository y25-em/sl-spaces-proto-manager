variable "client_name" {
  description = "Name of the client Space created under root."
  type        = string
}

variable "services" {
  description = "Service Space names to create under the client Space."
  type        = set(string)
}
