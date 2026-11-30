# poc-equipe-app

Dépôt de l'équipe applicative dans un POC Argo CD à deux projets : uniquement des fichiers values du
chart `helloworld` (dont les sources sont dans `chart/helloworld/`, publié sur ghcr.io). Il ne contient aucun objet du socle (namespace, SecretStore,
ServiceAccount de lecture des secrets) : ils sont fournis par la plateforme (`poc-plateforme`).

Un dossier par release dans `releases/` : `helm-chart.yaml` (chart, registre OCI et version, choisis par
l'équipe), `values.yaml` (configuration) et `values-image.yaml` (image). Chaque dossier crée une Application,
sans intervention de la plateforme ; un dépôt vide n'en crée aucune.

| Release | Rôle |
|---|---|
| `demo-api` | Lit un mot de passe dans le SecretStore `vault` de la plateforme, par un ExternalSecret du chart |
| `demo-front` | Appelle l'API par son nom de Service |
