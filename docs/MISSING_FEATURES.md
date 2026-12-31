# Missing Features & External Configuration Requirements

No invented credentials or private infrastructure are bundled. The following features remain optional and user-configurable:

1. **Account Server & Watch Party:** Configure `accountServer` in `lib/data/server_config.dart` (or GitHub secret `SERVER_CONFIG`) with your own PocketBase + Party hooks server URL.
2. **In-App Auto-Updater:** Configure `updateListAddresses` in `lib/data/server_config.dart` pointing to your own signed `latest.json` release manifest.
3. **Optional Tracker/API Keys (`lib/data/tracker_secrets.dart` or `TRACKER_SECRETS` secret):**
   - `wetrakrClientId` — required only for WeTrakr sync.
   - `redditClientId` — required only for Reddit IPTV catalog discovery.
   - `subtitleDbKey` — optional fallback key for Subtitle DB hourly rate limits.
4. **Release Signing Keystore:** Provide `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, and `KEY_PASSWORD` as GitHub Secrets for signed production releases in `.github/workflows/android-release.yml`.
5. **Reference APK Comparison:** Upload an original VyseTV ARM64 APK if pixel-level runtime comparison against a prebuilt binary is desired.
