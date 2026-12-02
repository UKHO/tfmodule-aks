# Implementation Plan: AKS module documentation review

**Branch**: `325913-review-rationalise-kubernetes-platform-docs` | **Date**: 2026-12-02 | **Spec**: [spec.md](spec.md)

**Source PBI**: Azure DevOps #325913 | **Master plan**: `platform-operations/specs/325913-review-rationalise-kubernetes-platform-docs/plans/master-plan.md`

## Summary

Correct the README structure and usage example against the module. Record gaps for M017; open a PR to `main`.

## Technical Context

Markdown, PowerShell 7 and Terraform HCL. No Terraform source, infrastructure or cluster change is planned.

## Constitution Check

No `.specify/memory/constitution.md` exists in this checkout. Apply the factory's test-first and safety rules.

## Project Structure

### Documentation (this feature)

```text
specs/325913-review-rationalise-kubernetes-platform-docs/
  pbi-brief.md
  spec.md
  plan.md
  tasks.md
```

### Source Code (this repository)

`README.md`, `variables.tf` and `main.tf`.

## Verification

Write and run failing checks for the malformed Markdown and example before editing. Check the example's module arguments against `variables.tf`, distinguish caller-defined variables from module inputs, and check links. No Terraform apply, cluster command or live deployment is required.

## Complexity Tracking

None — documentation review only.
