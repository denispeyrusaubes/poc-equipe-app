# poc-equipe-app

Dépôt de l'équipe applicative dans un POC Argo CD à deux projets : uniquement des fichiers values du
chart `helloworld` (dont les sources sont dans `chart/helloworld/`, publié sur ghcr.io). Il ne contient aucun objet du socle (namespace, SecretStore,
ServiceAccount de lecture des secrets) : ils sont fournis par la plateforme (`poc-plateforme`).

Un dossier par release dans `values/int/` : `helm-chart.yaml` (chart, registre, version), `values.yaml`
(configuration) et `values-image.yaml` (image).

| Release | Rôle |
|---|---|
| `demo-api` | Lit un mot de passe dans le SecretStore `vault` de la plateforme, par un ExternalSecret du chart |
| `demo-front` | Appelle l'API par son nom de Service |
