# Spacelift Spaces Manager

Creates each client Space, applies the shared defaults for `managed` clients, and creates a client API key with a role scoped to that client's Space.

## Test the manager

1. In Spacelift, manually create an initial API key with root-admin access.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and fill in the required values.
3. Edit `config/clients.yml`. Use `management_type: managed` with a `services` list for group-managed Spaces, or `management_type: self` for a client that will manage its own child Spaces.
4. Run Terraform from this repository:

   ```sh
   terraform init
   terraform plan
   terraform apply
   ```

   The manager creates root client Spaces, default child Spaces for `managed` clients, and one API key per client. `self` clients receive `Space Admin`; `managed` clients receive `Space Reader` on their client Space.

## Set up a self-managed client

1. In Spacelift, enable **Organization settings → Access control center → Spaces → Allow space admins to create and edit child spaces**.
2. For the current `Client_D` example, read its Space ID and API credentials from this workspace's outputs:

   ```sh
   terraform output -json client_space_ids | jq -r '.Client_D'
   terraform output -json client_api_key_credentials | jq -r '.Client_D.id'
   terraform output -json client_api_key_credentials | jq -r '.Client_D.secret'
   ```

3. Continue with the [client repository](https://github.com/y25-em/sl-spaces-proto-client).
