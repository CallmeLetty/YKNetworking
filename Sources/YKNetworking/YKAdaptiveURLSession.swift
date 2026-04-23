import Foundation

/// Factory for `URLSession` instances that encode adaptation policy without reachability preflight.
public enum YKAdaptiveURLSession {
    /// Builds a session with the supplied configuration after applying the access policy.
    public static func make(
        configuration: URLSessionConfiguration,
        policy: YKNetworkAccessPolicy = .userInitiated,
        delegate: URLSessionDelegate? = nil,
        delegateQueue: OperationQueue? = nil
    ) -> URLSession {
        configuration.yk_applyAccessPolicy(policy)
        return URLSession(
            configuration: configuration,
            delegate: delegate,
            delegateQueue: delegateQueue
        )
    }

    /// Convenience for default configuration.
    public static func makeDefault(
        policy: YKNetworkAccessPolicy = .userInitiated,
        delegate: URLSessionDelegate? = nil,
        delegateQueue: OperationQueue? = nil
    ) -> URLSession {
        make(
            configuration: URLSessionConfiguration.default,
            policy: policy,
            delegate: delegate,
            delegateQueue: delegateQueue
        )
    }
}
