# Define all hardcoded local variable and local variables looked up from data resources
locals {
  stack_name                  = "opentelemetry-collector"
  stack_fullname              = "${local.stack_name}-service-stack"
  name_prefix                 = "${local.stack_name}-${var.environment}"
  global_prefix               = "global-${var.environment}"
  service_name                = "opentelemetry-collector"
  container_port              = "4318"

  docker_repo                 = "opentelemetry-collector"
  lb_listener_rule_priority   = 220
  lb_listener_paths           = [ "/v1/traces", "/v1/metrics", "/v1/logs" ]
  healthcheck_path            = "/v1/traces" #This is specific for the Loadbalancer
  healthcheck_matcher         = "405" #This is specific for the Loadbalancer

  # OTEL Custom collector container health check endpoint
  container_healthcheck_port    = "13133"
  container_healthcheck_path    = "/health"
  container_healthcheck_matcher = "200"

  vpc_name                    = local.stack_secrets["vpc_name"]
  application_subnet_ids      = data.aws_subnets.application.ids

  stack_secrets              = jsondecode(data.vault_generic_secret.stack_secrets.data_json)
  application_subnet_pattern = local.stack_secrets["application_subnet_pattern"]

  task_environment = [
    {
      "name": "GOMEMLIMIT",
      "value": var.go_mem_limit
    }
  ]

}
