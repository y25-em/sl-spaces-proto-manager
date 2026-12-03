resource "spacelift_policy" "platform_plan_test" {
  name        = "Platform Plan Policy Test"
  description = "Test policy"
  type        = "PLAN"
  body        = file("${path.module}/policies/platform-plan-test.rego")
  space_id    = spacelift_space.platform.id
  labels      = ["autoattach:*"]
}
