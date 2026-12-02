# Changelog

## 0.6.2

- Restore Julia 1.10 support while retaining the current KLU implementation.
  Use the SparseArrays SuiteSparse initializer when available; older versions
  initialize the allocator eagerly during module loading.
- Permit the Julia 1.10 LinearAlgebra, SparseArrays and test Serialization
  stdlibs. SuiteSparse_jll compatibility remains unchanged.
