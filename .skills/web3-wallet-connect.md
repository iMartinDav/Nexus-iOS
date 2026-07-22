---
name: Web3 Wallet Connect
description: Integrating WalletConnect for dApps
tags: [web3, walletconnect, crypto]
---
# WalletConnect

```swift
import WalletConnectSign
import Foundation

class WalletConnector {
    func connect() async {
        let namespaces: [String: ProposalNamespace] = [
            "eip155": ProposalNamespace(
                chains: [Blockchain("eip155:1")!],
                methods: ["eth_sendTransaction", "personal_sign"],
                events: ["accountsChanged"]
            )
        ]
        
        do {
            let uri = try await Sign.instance.connect(requiredNamespaces: namespaces)
            // Show URI to user (QR code or deep link)
        } catch {
            print(error)
        }
    }
}
```
