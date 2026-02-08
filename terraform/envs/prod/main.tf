module "network" {
  source = "../../modules/network"
  name   = var.name
  cidr   = var.vpc_cidr
}

module "alb" {
  source              = "../../modules/alb"
  name                = var.name
  vpc_id              = module.network.vpc_id
  public_subnet_ids   = module.network.public_subnet_ids
  certificate_arn     = var.acm_certificate_arn
}

module "ecs" {
  source             = "../../modules/ecs"
  name               = var.name
  vpc_id             = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids
  alb_sg_id          = module.alb.alb_security_group_id
  target_group_arn   = module.alb.target_group_arn
  image              = var.image
}

module "waf" {
  source     = "../../modules/waf"
  name       = var.name
  alb_arn    = module.alb.alb_arn
}

module "logging" {
  source = "../../modules/logging"
  name   = var.name
}
