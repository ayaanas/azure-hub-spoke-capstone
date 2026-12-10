# Azure Hub-and-Spoke Capstone

## Overview

Azure hub-and-spoke network deployed in Sweden Central
using Terraform and GitHub Actions.

## Architecture

```mermaid
flowchart TD
 A[GitHub Actions] -->|OIDC| B[Azure]
 A --> C[Terraform Remote State]
 B --> D[Hub VNet]
 D --> E[Azure Firewall Basic]
 D --> F[Shared Subnet]
 D --> G[Firewall Management Subnet]
 E <--> H[Spoke 1 - Private VM]
 E <--> I[Spoke 2 - Private VM]
 E --> J[Log Analytics]
```

## Network Configuration

| Resource | CIDR |
|---|---|
| Hub VNet | 10.0.0.0/16 |
| Shared subnet | 10.0.1.0/24 |
| Firewall subnet | 10.0.2.0/26 |
| Management subnet | 10.0.3.0/26 |
| Spoke 1 VNet | 10.1.0.0/16 |
| Spoke 1 workload | 10.1.1.0/24 |
| Spoke 2 VNet | 10.2.0.0/16 |
| Spoke 2 workload | 10.2.1.0/24 |

## Repository Structure

- modules/hub: Hub network, firewall and diagnostics.
- modules/spoke: Reusable spoke network, NSG, routes and VM.
- environments: Environment-specific configuration.
- .github/workflows: Terraform CI/CD workflows.
- main.tf: Module integration.
- peering.tf: Bidirectional VNet peerings.
- backend.tf: Remote state configuration.
- versions.tf: Terraform and provider versions.
- variables.tf: Typed input variables.
- outputs.tf: Infrastructure outputs.

## Bootstrap

- Create Azure resource groups in Sweden Central.
- Create Azure Storage and a private state container.
- Disable storage shared key authentication.
- Create planning and deployment managed identities.
- Configure OIDC federated credentials.
- Configure scoped RBAC permissions.
- Configure GitHub repository variables.
- Configure the protected dev environment.

## Deployment

1. Create a feature branch.
2. Open a pull request.
3. Run Terraform fmt, init, validate and plan.
4. Merge into protected main.
5. Generate a fresh saved Terraform plan.
6. Approve the dev environment.
7. Apply the saved plan.
8. Verify that Terraform reports no changes.

## Security

- OIDC authentication.
- Microsoft Entra ID remote state authentication.
- Azure Blob state locking.
- Private Linux virtual machines.
- Centralized Azure Firewall Basic.
- Workload network security groups.
- No direct spoke-to-spoke peering.
- Hub destruction protection.
- Serialized deployments.
- Encrypted saved plans.

## Verification

Expected results:

- Spoke 1 to Spoke 2 ICMP: Allow.
- Spoke 2 to Spoke 1 ICMP: Deny.
- Effective routes point to the firewall.
- Log Analytics records Allow and Deny actions.
- Follow-up Terraform plan reports no changes.

Actual evidence will be added after deployment.

## Cleanup

Remove destruction protection through a reviewed PR.
Generate a saved destroy plan using the pipeline.
Approve and apply the destroy plan.
Remove bootstrap resources only after workload cleanup
and required state retention.

