# GKE `prod`

Terraform for the `prod` GKE cluster (`us-central1-f`, project `gen-lang-client-0479899208`)
and its node pools. State lives in `gs://gen-lang-client-0479899208-tfstate/gke/prod`.

The cluster was created by hand on 2025-06-28 and brought under Terraform with the
`import` blocks in `imports.tf`. Once the import has been applied those blocks are
no-ops and can be deleted.

```bash
gcloud container clusters get-credentials prod --zone us-central1-f --project gen-lang-client-0479899208
terraform init
terraform plan   # expect: 2 to import, 0 to add, 0 to change, 0 to destroy
terraform apply  # writes state only
```

Node pools are separate `google_container_node_pool` resources; the cluster ignores
`node_pool`, `node_config` and `initial_node_count` so the two never fight.

Fields GKE manages itself (node/master versions under auto-upgrade, node image,
DNS endpoint hostname) are intentionally left out of the config.
