import Foundation
import Network

/// Observes path updates for user-visible status. Do not use this to decide whether to call `URLSession`;
/// start the task and let `waitsForConnectivity` handle transient loss of connectivity.
public final class YKNetworkPathMonitor: @unchecked Sendable {
    private let monitor: NWPathMonitor
    private let queue: DispatchQueue

    public init(label: String = "yknetworking.path.monitor") {
        monitor = NWPathMonitor()
        queue = DispatchQueue(label: label)
    }

    public var currentSnapshot: YKNetworkPathSnapshot {
        YKNetworkPathSnapshot(path: monitor.currentPath)
    }

    public func start(onUpdate: @escaping @Sendable (YKNetworkPathSnapshot) -> Void) {
        monitor.pathUpdateHandler = { path in
            onUpdate(YKNetworkPathSnapshot(path: path))
        }
        monitor.start(queue: queue)
    }

    public func cancel() {
        monitor.cancel()
    }
}
