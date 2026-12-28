# Working in this fork

This is a fork of [gdnc](https://github.com/anomaleigh/gdnc), which compiles
a Godot project's GDScript to C++ at export. It carries its own fixes on a
fixed upstream base: `v1.0.0-rc6.10` (`c3d983f`). How gdnc works is in
[docs/architecture.md](docs/architecture.md), and the design and its
decisions in [requirements.md](requirements.md).

## Commits

- The subject is imperative: "Fix the remap of an empty script".
- A body only for a fact the diff cannot show, such as why the fix is here
  and not elsewhere, or what the engine does that makes it necessary.
- One fix is one commit, with its conformance test in
  `tests/conformance/gdnc/`. The test fails without the fix.

## Upstream's code

- Upstream's code is read before it is built or run, its tools included.
- A rebase onto an upstream release starts with reading upstream's diff from
  the old base to the new one. It is never automatic.
