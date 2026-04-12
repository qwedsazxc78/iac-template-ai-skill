resource "helm_release" "this" {
  name             = var.name
  repository       = "https://kubernetes.github.io/ingress-nginx"
  chart            = "ingress-nginx"
  version          = var.install_version
  namespace        = var.namespace
  create_namespace = true

  values = [
    file("${path.module}/configs-${var.env}.yaml")
  ]
}
