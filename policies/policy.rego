package cicd

default allow = false

allow {
  input.pipeline == "mlops-platform-ci"
  not violates_change_window
  input.change_type == "infrastructure"
  input.approvals >= 2
}

violates_change_window {
  input.environment == "production"
  input.change_window == "frozen"
}
