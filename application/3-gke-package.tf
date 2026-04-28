##################################################################################
# Helm Packages
##################################################################################
module "ingress_nginx" {
  source          = "./modules/helm/ingress-nginx"
  name            = "ingress-nginx"
  install_version = "4.7.0"
  env             = local.env

  depends_on = [google_container_cluster.primary, google_container_node_pool.default]
}

module "cert_manager" {
  source          = "./modules/helm/cert-manager"
  name            = "cert-manager"
  install_version = "v1.13.0"
  env             = local.env

  depends_on = [google_container_cluster.primary, google_container_node_pool.default]
}
