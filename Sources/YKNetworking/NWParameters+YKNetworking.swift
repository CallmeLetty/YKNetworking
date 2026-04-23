import Network

public extension NWParameters {
    /// Applies adaptation flags so connections respect constrained and expensive semantics.
    ///
    /// Prefer describing needs with these booleans instead of forcing a specific radio technology.
    static func yk_adaptive(
        prohibitConstrainedPaths: Bool = false,
        prohibitExpensivePaths: Bool = false
    ) -> NWParameters {
        let parameters = NWParameters.tcp
        parameters.prohibitConstrainedPaths = prohibitConstrainedPaths
        parameters.prohibitExpensivePaths = prohibitExpensivePaths
        return parameters
    }
}
