// swift-tools-version:5.9
import PackageDescription

let version = "1.9.0"
let artifactBaseURL = "https://github.com/spm-binary/xctest-dynamic-overlay-artifacts/releases/download/\(version)"

let package = Package(
  name: "xctest-dynamic-overlay",
  platforms: [
    .iOS(.v13),
    .macOS(.v10_15),
    .tvOS(.v13),
    .watchOS(.v6),
  ],
  products: [
    .library(
      name: "IssueReporting",
      targets: [
        "IssueReporting",
        "IssueReportingPackageSupport",
      ]
    ),
    .library(
      name: "IssueReportingTestSupport",
      targets: [
        "IssueReportingTestSupport",
        "IssueReportingPackageSupport",
      ]
    ),
    .library(
      name: "XCTestDynamicOverlay",
      targets: [
        "XCTestDynamicOverlay",
        "IssueReporting",
        "IssueReportingPackageSupport",
      ]
    ),
  ],
  targets: [
    .binaryTarget(
      name: "IssueReportingPackageSupport",
      url: "\(artifactBaseURL)/IssueReportingPackageSupport.xcframework.zip",
      checksum: "adf269c108578c4462e951263b1749f71d576ba47c3140bc690789dba988f724"
    ),
    .binaryTarget(
      name: "IssueReporting",
      url: "\(artifactBaseURL)/IssueReporting.xcframework.zip",
      checksum: "23a49f3814ee3732650e43537f53524dc54842b7a4f98c1bc3efcba7d48c7e16"
    ),
    .binaryTarget(
      name: "IssueReportingTestSupport",
      url: "\(artifactBaseURL)/IssueReportingTestSupport.xcframework.zip",
      checksum: "e68a0ab381418259c4dc8651398a6a70d9d5cfe184fe8408db95cd31a2f2a8ad"
    ),
    .binaryTarget(
      name: "XCTestDynamicOverlay",
      url: "\(artifactBaseURL)/XCTestDynamicOverlay.xcframework.zip",
      checksum: "0dd37e619092012ba67d4a355ee9d78ed6828968f2390691872e05629112d4eb"
    ),
  ]
)
