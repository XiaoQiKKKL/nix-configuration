{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kubectl
    kubernetes-helm
  ];
  home.sessionVariables.KUBECONFIG = "/home/xiaoqi/.kube/k3s.yaml";
}
