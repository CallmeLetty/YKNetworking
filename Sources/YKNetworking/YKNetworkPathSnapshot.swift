import Foundation
import Network

/// A lightweight snapshot of `NWPath` suitable for UI and logging.
///
/// Use this to explain why a task may be waiting, not to gate whether you start a request.
/// Prefer starting work and relying on `waitsForConnectivity` instead of reachability preflight.
public struct YKNetworkPathSnapshot: Sendable, Equatable {
    public var status: NWPath.Status
    public var isExpensive: Bool
    public var isConstrained: Bool
    public var supportsIPv4: Bool
    public var supportsIPv6: Bool
    public var usesWiFi: Bool
    public var usesCellular: Bool
    public var usesWiredEthernet: Bool

    public init(path: NWPath) {
        status = path.status
        isExpensive = path.isExpensive
        if #available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *) {
            isConstrained = path.isConstrained
        } else {
            isConstrained = false
        }
        supportsIPv4 = path.supportsIPv4
        supportsIPv6 = path.supportsIPv6
        usesWiFi = path.usesInterfaceType(.wifi)
        usesCellular = path.usesInterfaceType(.cellular)
        usesWiredEthernet = path.usesInterfaceType(.wiredEthernet)
    }
}
