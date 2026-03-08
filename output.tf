output "infrastructure" {
  value = {
    security = module.security,
    storage = module.storage,
    compute = module.compute
  }
}
