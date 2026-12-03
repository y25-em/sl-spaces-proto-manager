# Spacelift Spaces Manager

Creates a `Platform` Space under `root`, then creates client Spaces beneath it. `Platform` does not inherit from `root`; all client Spaces inherit from `Platform`. Self-managed client stacks receive a Space Admin role that cannot detach policies.

## Test the manager

1. In Spacelift, manually create an initial API key with root-admin access.
2. Copy `bootstrap/terraform.tfvars.example` to `bootstrap/terraform.tfvars` and fill in the required values.
3. Create the manager stack:

   ```sh
   terraform -chdir=bootstrap init
   terraform -chdir=bootstrap plan
   terraform -chdir=bootstrap apply
   ```

4. Edit `config/clients.yml`. Use `management_type: managed` with a `services` list for group-managed Spaces, or `management_type: self` with a `repository` for a client that will manage its own child Spaces. The manager creates a stack linked to that repository.

   The manager creates `Platform` under `root`, client Spaces under `Platform`, and default child Spaces for `managed` clients. It creates a test Plan policy in `Platform` with `autoattach:*` so client stacks inherit it. For `self` clients, the manager also creates a stack in the client Space and grants it a custom Space Admin role without `POLICY_DETACH`.

## Set up a self-managed client

1. In Spacelift, enable **Organization settings → Access control center → Spaces → Allow space admins to create and edit child spaces**.
2. Read the client's Space ID from the `Spaces Manager` stack outputs. The client stack uses Spacelift's run token.

3. Continue with the [client repository](https://github.com/y25-em/sl-spaces-proto-client).
