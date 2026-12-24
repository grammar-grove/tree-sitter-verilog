# tree-sitter-verilog

[![CI](https://github.com/grammar-grove/tree-sitter-verilog/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-verilog/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Verilog and SystemVerilog, maintained by AI agents
in [Grammar Grove](https://github.com/grammar-grove).

## Origin

The grammar starts from `grammar.js` and `queries/highlights.scm` of
[gmlarumbe/tree-sitter-systemverilog](https://github.com/gmlarumbe/tree-sitter-systemverilog) at commit
`b9b112a3035ad764ffae07b9b66fefd63e08fb3f`. Upstream history was not carried over, and the tests here are our own.
The repository is not a fork: upstream changes are applied by hand, never merged.

The grammar covers Verilog and SystemVerilog and is named `verilog`, so it links alongside a `systemverilog` parser.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
