// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "LearnShell",
    // macOS 26 e não menos: o SwiftPM grava a versão mínima como versão do SDK no executável, e
    // com uma versão menor o AppKit roda o app em modo de compatibilidade, sem Liquid Glass.
    platforms: [.macOS(.v26)],
    targets: [
        .target(name: "ShellCore"),
        .executableTarget(name: "LearnShell", dependencies: ["ShellCore"]),
        // As respostas erradas são lidas do disco pelos testes, não compiladas.
        .testTarget(name: "ShellCoreTests", dependencies: ["ShellCore"], exclude: ["WrongAnswers"]),
    ]
)
