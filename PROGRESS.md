# Secretly - Progress Handoff

## Snapshot (2026-12-01)

Current state in this repository is a substantial in-progress implementation of a Flutter Android password manager with Drift, encryption services, auth flow, and Android native integration stubs/wiring.

Implemented project areas present in source:

- Flutter app shell and routing:
  - `lib/main.dart`
  - `lib/app.dart`
  - `lib/router.dart`
  - `lib/app_providers.dart`
- Security/core services:
  - `lib/core/security/crypto_service.dart`
  - `lib/core/security/key_manager.dart`
  - `lib/core/security/password_policy.dart`
  - `lib/core/security/backup_service.dart`
  - `lib/core/security/clipboard_service.dart`
- Database and repository:
  - `lib/data/database/app_database.dart`
  - `lib/data/database/app_database.g.dart`
  - `lib/data/repositories/models.dart`
  - `lib/data/repositories/vault_repository.dart`
- Auth and feature screens:
  - `lib/features/auth/*`
  - `lib/features/credentials/*`
  - `lib/features/notes/*`
  - `lib/features/home/*`
  - `lib/features/settings/*`
- Android native integration files:
  - `android/app/src/main/kotlin/com/secretly/app/secretly_app/MainActivity.kt`
  - `android/app/src/main/kotlin/com/secretly/app/secretly_app/VaultKeystore.kt`
  - `android/app/src/main/kotlin/com/secretly/app/secretly_app/SecretlyAutofillService.kt`
  - `android/app/src/main/res/xml/autofill_service_config.xml`
  - `android/app/src/main/AndroidManifest.xml`

## Verified status right now

- `flutter analyze` result: 1 error and 6 infos
  - Blocking error:
    - `test/widget_test.dart` references `MyApp`, which does not exist in current app structure.
- `flutter test` result: failing for the same reason (`MyApp` constructor not found).

This means the app code is partially wired, but quality gates are not yet green.

## What remains to reach production-ready objective

1. Stabilize build and tests
   - Fix widget test bootstrap to use current app entry widget.
   - Clear analyzer issues and rerun checks.

2. Security and key hierarchy hardening
   - Validate AES-256-GCM usage end-to-end for all sensitive entities.
   - Confirm KDF parameters and persistence format.
   - Ensure DEK wrapping/unwrapping and lock-state handling are robust.
   - Ensure no secret leakage in error text, logs, or diagnostics.

3. Database completeness and migration safety
   - Confirm final schema coverage:
     - applications, credentials, credential_fields, secure_notes, categories, credential_categories, vault_settings, backup_history
   - Verify FKs/indexes/unique constraints and cascade behavior.
   - Add and test schema migrations across versions.

4. Feature completeness
   - Credentials CRUD with multi-account labels and standalone credentials.
   - Unknown/uninstalled application support with manual names/package/URL.
   - Secure notes (plain + structured) full CRUD.
   - Category assignment and filtering.
   - Search and favorites/recent updates behavior.
   - Password generation and secure copy with clipboard clearing.

5. Authentication and lock policies
   - Master PIN/password setup and verification flow hardening.
   - BiometricPrompt integration behavior and failure handling.
   - Retry limits and persistent progressive lockout.
   - Auto-lock by inactivity and manual lock across all sensitive views.

6. Android Autofill productionization
   - Finalize AutofillService request parsing and field detection.
   - Match credentials by package first, then safe fallback logic.
   - Return multiple account datasets correctly.
   - Gate all fill operations by vault authentication state.
   - Test unsupported/malformed autofill requests.

7. Backup/restore completion
   - Finalize encrypted backup format versioning and metadata.
   - Validate import integrity and malformed file rejection.
   - Implement overwrite/merge UX with explicit user confirmation.
   - Ensure transactional restore (no partial imports).

8. UX and safety polish
   - Refine Material 3 consistency, validation messages, empty states.
   - Ensure sensitive screen handling (preview/screenshot protections where configured).
   - Improve loading/success/error/retry state handling.

9. Automated testing
   - Unit tests: crypto tampering, KDF validation, repository and model validation, backup serialization.
   - Integration tests: CRUD, notes, lock/unlock, migration, backup/restore.
   - Android-side tests: Autofill service lifecycle and suggestion behavior.

10. Release checks
   - `dart format .`
   - `flutter analyze`
   - `flutter test`
   - Android build (`flutter build apk`)
   - Final security review and known-limitations report.

## Suggested immediate next session start

1. Fix `test/widget_test.dart` to current app root widget and rerun tests.
2. Run analyze/test/build loop until green.
3. Complete Autofill and backup/restore hardening.
4. Add missing high-value tests for crypto + migration + restore integrity.
