resource "helm_release" "this" {
  name             = var.name
  repository       = "https://charts.jetstack.io"
  chart            = "cert-manager"
  version          = var.install_version
  namespace        = var.namespace
  create_namespace = true

  set = [
    {
      name  = "crds.enabled"
      value = "true"
    }
  ]

  values = [
    file("${path.module}/configs-${var.env}.yaml")
  ]
}
