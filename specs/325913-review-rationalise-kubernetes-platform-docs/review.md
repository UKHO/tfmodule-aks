# Review gaps: tfmodule-aks README

## Corrected

- Replaced the malformed README structure and empty heading.
- Separated required module inputs, optional module inputs, and caller-owned
  Terraform values.
- Replaced private-endpoint and Flux names that did not exist as module inputs
  with the inputs declared in `variables.tf`.
- Added a module output summary and a complete required-input usage example.

## Unresolved gaps

- The README still points at the repository source without a release tag or
  commit pin. This is a usage choice for consumers, not an implementation bug,
  and should be reviewed centrally for source-module versioning conventions.
- The README does not enumerate every optional input with descriptions.
  `variables.tf` remains the authoritative and complete reference.
