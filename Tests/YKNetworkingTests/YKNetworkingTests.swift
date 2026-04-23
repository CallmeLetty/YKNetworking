import Foundation
import Network
import Testing
@testable import YKNetworking

@Test func accessPolicyAppliesToURLSessionConfiguration() {
    let policy = YKNetworkAccessPolicy(
        waitsForConnectivity: false,
        allowsConstrainedNetworkAccess: false,
        allowsExpensiveNetworkAccess: true
    )
    let configuration = URLSessionConfiguration.ephemeral
    configuration.yk_applyAccessPolicy(policy)
    #expect(configuration.waitsForConnectivity == false)
    #expect(configuration.allowsConstrainedNetworkAccess == false)
    #expect(configuration.allowsExpensiveNetworkAccess == true)
}

@Test func factoryConfigurationsApplyPolicy() {
    let policy = YKNetworkAccessPolicy.discretionaryConservative
    let defaultConfiguration = URLSessionConfiguration.yk_default(policy: policy)
    #expect(defaultConfiguration.waitsForConnectivity == true)
    #expect(defaultConfiguration.allowsConstrainedNetworkAccess == false)
    #expect(defaultConfiguration.allowsExpensiveNetworkAccess == false)

    let ephemeralConfiguration = URLSessionConfiguration.yk_ephemeral(policy: policy)
    #expect(ephemeralConfiguration.waitsForConnectivity == true)
    #expect(ephemeralConfiguration.allowsConstrainedNetworkAccess == false)
    #expect(ephemeralConfiguration.allowsExpensiveNetworkAccess == false)
}

@Test func adaptiveURLSessionUsesAppliedPolicy() {
    let policy = YKNetworkAccessPolicy(
        waitsForConnectivity: true,
        allowsConstrainedNetworkAccess: true,
        allowsExpensiveNetworkAccess: false
    )
    let session = YKAdaptiveURLSession.make(
        configuration: .ephemeral,
        policy: policy
    )
    let applied = session.configuration
    #expect(applied.waitsForConnectivity == true)
    #expect(applied.allowsConstrainedNetworkAccess == true)
    #expect(applied.allowsExpensiveNetworkAccess == false)
}

@Test func nwParametersAdaptiveSetsProhibitedPaths() {
    let parameters = NWParameters.yk_adaptive(
        prohibitConstrainedPaths: true,
        prohibitExpensivePaths: true
    )
    #expect(parameters.prohibitConstrainedPaths == true)
    #expect(parameters.prohibitExpensivePaths == true)
}

@Test func pathSnapshotCapturesStatus() {
    let monitor = NWPathMonitor()
    let snapshot = YKNetworkPathSnapshot(path: monitor.currentPath)
    #expect(snapshot.status == monitor.currentPath.status)
    #expect(snapshot.isExpensive == monitor.currentPath.isExpensive)
}

@Test func metadataVersionIsNonEmpty() {
    #expect(YKNetworkingMetadata.version.isEmpty == false)
}
