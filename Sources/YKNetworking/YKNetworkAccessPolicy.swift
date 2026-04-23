import Foundation

/// Declares how your app should use the network relative to constrained and expensive paths,
/// instead of branching on interface kinds such as Wi‑Fi versus cellular.
///
/// Map these flags to `URLSessionConfiguration` and, when using `Network.framework`, to
/// `NWParameters` so the system can satisfy or queue work according to user settings like Low Data Mode.
public struct YKNetworkAccessPolicy: Sendable, Hashable {
    /// When `true`, `URLSession` waits for a usable path instead of failing fast while offline.
    public var waitsForConnectivity: Bool

    /// When `false`, requests do not run on constrained paths (for example Low Data Mode or Personal Hotspot constraints).
    public var allowsConstrainedNetworkAccess: Bool

    /// When `false`, requests do not run on expensive paths (typically metered cellular).
    public var allowsExpensiveNetworkAccess: Bool

    public init(
        waitsForConnectivity: Bool = true,
        allowsConstrainedNetworkAccess: Bool = true,
        allowsExpensiveNetworkAccess: Bool = true
    ) {
        self.waitsForConnectivity = waitsForConnectivity
        self.allowsConstrainedNetworkAccess = allowsConstrainedNetworkAccess
        self.allowsExpensiveNetworkAccess = allowsExpensiveNetworkAccess
    }

    /// Default for user‑initiated transfers: wait for connectivity and allow the system to choose among paths.
    public static let userInitiated = YKNetworkAccessPolicy(
        waitsForConnectivity: true,
        allowsConstrainedNetworkAccess: true,
        allowsExpensiveNetworkAccess: true
    )

    /// Use for large discretionary sync: avoid constrained and expensive paths; still waits instead of reachability preflight.
    public static let discretionaryConservative = YKNetworkAccessPolicy(
        waitsForConnectivity: true,
        allowsConstrainedNetworkAccess: false,
        allowsExpensiveNetworkAccess: false
    )

}
