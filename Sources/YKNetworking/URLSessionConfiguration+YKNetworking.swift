import Foundation

public extension URLSessionConfiguration {
    /// Applies a ``YKNetworkAccessPolicy`` to this configuration in place and returns `self`.
    @discardableResult
    func yk_applyAccessPolicy(_ policy: YKNetworkAccessPolicy) -> URLSessionConfiguration {
        waitsForConnectivity = policy.waitsForConnectivity
        allowsConstrainedNetworkAccess = policy.allowsConstrainedNetworkAccess
        allowsExpensiveNetworkAccess = policy.allowsExpensiveNetworkAccess
        return self
    }

    /// Returns a new ephemeral configuration with the policy applied.
    static func yk_ephemeral(policy: YKNetworkAccessPolicy = .userInitiated) -> URLSessionConfiguration {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.yk_applyAccessPolicy(policy)
        return configuration
    }

    /// Returns a new default configuration with the policy applied.
    static func yk_default(policy: YKNetworkAccessPolicy = .userInitiated) -> URLSessionConfiguration {
        let configuration = URLSessionConfiguration.default
        configuration.yk_applyAccessPolicy(policy)
        return configuration
    }
}
