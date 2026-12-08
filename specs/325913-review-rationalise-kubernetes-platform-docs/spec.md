# Feature Specification: AKS module documentation review

**Feature Branch**: `325913-review-rationalise-kubernetes-platform-docs`

**Created**: 2026-12-02

**Status**: Draft

**Source PBI**: Azure DevOps #325913

**Input**: PBI #325913; see `pbi-brief.md` and the master spec in `platform-operations`.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Accurate module reference (Priority: P1)

As a platform engineer, I need a readable and accurate module example so that I can understand its inputs and usage.

**Why this priority**: The README is malformed and its example has undeclared caller variables.

**Independent Test**: Check Markdown structure and compare the example's module arguments and caller references with `variables.tf` and `main.tf`.

**Acceptance Scenarios**:

1. **Given** the README, **When** it is rendered as Markdown, **Then** headings and code fences are well-formed.
2. **Given** the usage example, **When** it is compared with the module, **Then** module inputs and caller-defined values are distinguished and the example is internally consistent.

### Edge Cases

`aks_linux_node_*` values are caller inputs for user pools, not necessarily incorrect substitutes for `aks_system_node_*` module inputs. Do not equate them without evidence.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Correct README structure and verify its module example against the current implementation.
- **FR-002**: Explain or declare caller-supplied values used by the example; do not expose credential values.
- **FR-003**: Do not change Terraform module behaviour.

### Cross-repository dependencies

| Depends on | Repository | Why |
|---|---|---|
| M002 assessment | `platform-operations` | Records the review findings |
| M017 | `caris-platform-docs` | Consolidates the resulting gaps |

## Success Criteria *(mandatory)*

- **SC-001**: Markdown and example assertions pass, and the module arguments are verified against `variables.tf`.
- **SC-002**: The review outcome and unresolved gaps are available for M017.

## Considerations

| Area | Outcome |
|---|---|
| Documentation | Correct the module README |
| ADRs | None — no architecture decision changes |
| Runbooks | None — no operational procedure is introduced |
| Other NFRs | No deployed behaviour or secrets change; rollback by reverting the PR |

## Assumptions

The checked-out module is the authoritative source for the example; verify each documented claim before editing.
