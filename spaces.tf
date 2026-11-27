resource "spacelift_space" "test" {
  name             = "test"
  parent_space_id  = "root"
  inherit_entities = false
}