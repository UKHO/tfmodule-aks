# PBI 325913: Review and rationalise Kubernetes platform documentation

Source: Azure DevOps work item #325913
Master spec: `platform-operations/specs/325913-review-rationalise-kubernetes-platform-docs/`

## Description

Review the AKS module README against the module implementation and correct identified errors. Decision 0009 adds this repository after the M002 assessment.

## Acceptance Criteria

- The README is valid Markdown and its usage example is consistent with the module's actual inputs and behaviour.
- Review corrections are verified against the implementation and reviewed in a PR.

Other repositories own the ADR relocation and central gap list.

## Threat Model

Incorrect examples can cause configuration mistakes. Verify the documentation against the module; do not change infrastructure or handle secret values.

## Things To Consider

The README has an empty heading, an unrelated heading and an unclosed code fence. Its example uses caller-defined Linux user-pool variables that are not declared in the README; they are distinct from the module's system-pool inputs.

## Child Tasks

| ID | Title | State |
|---|---|---|
| 325924 | Review documentation | To Do |

## Linked Repositories

| Repository | Role |
|---|---|
| `tfmodule-aks` | This repository |
| `platform-operations` | Master plan and M002 assessment |
| `caris-platform-docs` | Central gap list |
