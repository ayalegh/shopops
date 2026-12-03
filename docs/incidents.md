# Incidents

## Incident 1 : pilote EBS CSI en CrashLoopBackOff (3 décembre 2026)
- **Symptôme** : l'add-on aws-ebs-csi-driver est resté à CREATING, terraform apply a échoué (délai de 20 minutes dépassé). Les pods ebs-csi-controller étaient en CrashLoopBackOff.
- **Cause** : les pods ne pouvaient pas joindre le service de métadonnées de l'instance (IMDS) pour obtenir leurs droits AWS (erreur "no EC2 IMDS role found"). La limite de sauts était à 1.
- **Résolution** : limite portée à 2 sur les deux instances (aws ec2 modify-instance-metadata-options), puis redémarrage du déploiement ebs-csi-controller. Les pods sont passés à 6/6 Running.
- **Leçon** : définir les paramètres IMDS des nœuds dans Terraform avec un launch template.

## Incident 2 : blocage S3 par le Learner Lab (3 décembre 2026)
- **Symptôme** : terraform apply a échoué sur aws_s3_bucket avec AccessDenied (explicit deny in a service control policy sur s3:GetBucketObjectLockConfiguration).
- **Cause** : le Learner Lab interdit un appel que Terraform fait automatiquement en relisant un bucket.
- **Résolution** : le bucket a été créé, puis retiré de l'état Terraform (terraform state rm). Seul le blocage d'accès public reste géré par Terraform.
- **Leçon** : certaines API sont bloquées par le Lab ; prévoir des contournements.

## Point d'attention : accès de Jenkins à EKS
LabRole est enregistré dans EKS comme nœud (EC2_LINUX, groupe system:nodes). Jenkins ne peut donc pas déployer avec ce rôle. Solution : compte de service jenkins-deployer (kubernetes/jenkins-rbac.yaml) et un kubeconfig dédié.
