# xctest-dynamic-overlay

SwiftPM binary mirror for `pointfreeco/xctest-dynamic-overlay`.

Upstream package:
`https://github.com/pointfreeco/xctest-dynamic-overlay`

This package preserves the upstream package identity and public product names,
while serving release-hosted XCFramework artifacts built by:
`https://github.com/spm-binary/xctest-dynamic-overlay-artifacts`

## SwiftPM Mirror

Configure SwiftPM to redirect the upstream URL to this binary mirror:

```sh
swift package config set-mirror \
  --original https://github.com/pointfreeco/xctest-dynamic-overlay \
  --mirror https://github.com/spm-binary/xctest-dynamic-overlay.git
```

Available products:

- `IssueReporting`
- `IssueReportingTestSupport`
- `XCTestDynamicOverlay`
