# Contributing

Start a branch from current `main`. Choose the library that owns the concept, then update its source, tests and study guide together. Explain the input contract and time and space complexity in the guide.

## Verify the example

Use Swift 6.0 or a newer Swift 6 toolchain from the repository root.

```sh
swift test
swift run foundations-demo
```

Include the smallest counterexample for a fix. Good test cases include empty input, repeated values, disconnected graphs and values close to integer limits. For a new algorithm, compare against a simple reference implementation on small inputs where possible. Summarize the result and any API changes in your pull request.

## Versioning

The four library products share a Swift package. Use a single package version when tagging a release. Treat incompatible public API or minimum toolchain changes as breaking, compatible additions as minor changes and compatible fixes as patches. Record affected products and migration notes in [Unreleased](CHANGELOG.md#unreleased). Pin a commit for reproducible work before a release.
