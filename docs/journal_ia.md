# Journal d'usage de l'IA — Projet DevSecOps

> Le modèle de la section 5.4 des consignes est absent : format repris du projet précédent.

| Date et étape | Outil IA et objectif du prompt | Ce que j'ai retenu | Ce que j'ai vérifié, modifié ou rejeté |
|---|---|---|---|
| 16/12/2026 – Fiche 1 (encadré) | Claude : lecture des consignes et de la fiche 1, repérage des incohérences | Sections 5.2/5.4 vides, titre « Également autorisé » erroné, questions de la tâche 2 absentes, `aws configure` sans jeton de session, `.tfstate` commités dans le dépôt fourni, Kubernetes 1.33 en support étendu, kubectl 1.36 trop récent | Vérifié sur les PDF (pages en image) et sur le dépôt cloné. Version de Kubernetes non modifiée (hors périmètre de la fiche) |
| 16/12/2026 – Fiche 1 (encadré) | Claude : explication du code Terraform fourni (VPC, NAT, EKS, node group, LabRole) et du calcul des 11 pods | Nœuds en privé + sortie par la NAT ; ARN de LabRole construit sans numéro de compte en dur ; 21 ressources attendues | Prédiction confirmée par `terraform plan` (21 to add). Modification de `eks.tf` faite par moi, vérifiée avec `git diff` |
| 16/12/2026 – Fiche 1 (encadré) | Erreur de ma part : identifiants AWS du Learner Lab collés dans la conversation | Ne jamais transmettre d'identifiants à une IA (section 5.3) | Session du Learner Lab relancée pour invalider ces identifiants (à confirmer) |
