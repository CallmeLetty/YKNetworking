import Foundation
import YKNetworking

let policy = YKNetworkAccessPolicy.userInitiated
let configuration = URLSessionConfiguration.ephemeral
configuration.yk_applyAccessPolicy(policy)
print("YKNetworking \(YKNetworkingMetadata.version)")
print("waitsForConnectivity=\(configuration.waitsForConnectivity)")
print("allowsConstrainedNetworkAccess=\(configuration.allowsConstrainedNetworkAccess)")
print("allowsExpensiveNetworkAccess=\(configuration.allowsExpensiveNetworkAccess)")
