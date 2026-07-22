# Security Rules

## Hardcoded Secrets
- NEVER commit API keys, private tokens, or passwords to the repository.
- Use environment variables, xcconfig files excluded from version control, or secure build pipelines to inject secrets.

## App Transport Security
- Maintain strict ATS compliance. Avoid using `NSAllowsArbitraryLoads` unless strictly required for specific legacy third-party domains.
- Document reasons for any ATS exceptions in the code.

## Secure Storage
- Use the iOS Keychain for storing sensitive user data (auth tokens, PII).
- Never use `UserDefaults` for sensitive information.

## Cryptography
- Use Apple's CryptoKit for cryptographic operations. Avoid rolling custom crypto.
- Ensure secure random number generators are used for nonces and keys.
