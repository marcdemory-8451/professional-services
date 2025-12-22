# Changes

I had to make changes to the default script and setup created by Google.

- The user that runs the terraform apply needs additional admin permissions for several GCP services. An additional step (4) is added to the bootstrap.sh script to check for and grant those permissions.
- Kroger requires that secrets be created in a single specific region, so many places where secrets are created were updated to always explicitly use us-central1.
- Kroger GCP accounts have a restriction preventing you from creating Cloud SQL DBs with a public IP address. The terraform was updated to create an additional subnet in the existing VPC, establishes private service connect so serverless services like Cloud SQL can be routed to using private IPs in the VPC, then the DB config is updated to use private IPs, and the Cloud Run config is updated to use private IPs on egress to the database.
- Because the database is no longer accessible from the public internet, and because the setup script must connect to the DB to run a migration, the setup bootstrap script must be run from a Google Cloud Workstation or another VM that is on the same VPC as the database. Cloud Shell will not work.
- When running on the GCP Workstation, you need to manually login to the gcloud CLI, set your GCP project cli config value, run the gcloud auth default credentials command, and also manually run the firebase cli login commands.
- Cloud workstation needs to have uv installed manually.