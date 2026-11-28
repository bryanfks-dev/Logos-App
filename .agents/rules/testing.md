---
trigger: always_on
---

# Testing: Always Write, Sync, Format, & Run Tests

- **Location & Mirrored Structure**: Place all tests in the `test/` directory, mirroring the folder and file structure of `lib/` (e.g., `lib/features/auth/login.dart` maps to `test/features/auth/login_test.dart`).
- **Write Tests for All Changes**: Write tests for every new feature, bug fix, behavior change, and regression fix.
- **Happy & Edge Cases**: Cover both happy paths and edge/failure cases (null or empty values, boundary conditions, invalid inputs, error states, and state transitions).
- **Keep Tests in Sync**: Whenever code in `lib/` is modified, added, or removed, update or add the corresponding tests in `test/` so the test suite always reflects the current implementation.
- **Format Before Testing**: Always run `dart format` on modified code and test files before running tests.
- **Run Tests to Finalize**: Always run `flutter test` after formatting and your final edits to verify all affected tests (and the suite) pass before completing the task.
