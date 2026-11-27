variable "parent_space_id" {
  description = "ID of the client Space under which service Spaces are created."
  type        = string
}

variable "services" {
  description = "Service Space names to create under the client Space."
  type        = set(string)
}
