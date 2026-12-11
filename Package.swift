// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "ComputerScienceFoundations",
    products: [
        .library(name: "Algorithms", targets: ["Algorithms"]),
        .library(name: "DataStructures", targets: ["DataStructures"]),
        .library(name: "DiscreteMathematics", targets: ["DiscreteMathematics"]),
        .library(name: "ProblemSolving", targets: ["ProblemSolving"]),
        .executable(name: "foundations-demo", targets: ["FoundationsDemo"])
    ],
    targets: [
        .target(name: "DataStructures"),
        .target(name: "Algorithms", dependencies: ["DataStructures"]),
        .target(name: "DiscreteMathematics"),
        .target(name: "ProblemSolving", dependencies: ["DataStructures"]),
        .executableTarget(name: "FoundationsDemo", dependencies: [
            "Algorithms", "DataStructures", "DiscreteMathematics", "ProblemSolving"
        ]),
        .testTarget(name: "AlgorithmsTests", dependencies: ["Algorithms"]),
        .testTarget(name: "DataStructuresTests", dependencies: ["DataStructures"]),
        .testTarget(name: "DiscreteMathematicsTests", dependencies: ["DiscreteMathematics"]),
        .testTarget(name: "ProblemSolvingTests", dependencies: ["ProblemSolving"])
    ]
)
