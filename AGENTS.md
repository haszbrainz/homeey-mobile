# Project Instructions

## Tech Stack

- Flutter
- Bloc/Cubit
- GoRouter
- Clean Architecture
- Dio
- Hive

## Architecture Rules

- Use a feature-first folder structure.
- UI must not call data sources directly — it should only communicate with Bloc/Cubit.
- Bloc calls the usecase.
- Usecase calls the repository interface.
- Repository implementation calls the remote/local data source.
- Use bloc for complex state and use cubit for simple state.
- Refactor the code if it get complex and hard to maintain in the future. Make the code simple and clean.

## Code Style

- Follow existing patterns in the project.
- Do not change the folder structure without strong justification.
- Do not rename classes or files unless explicitly requested.
- Do not remove existing code unless necessary.
- Use Freezed where appropriate, especially for Bloc states.
- If a widget is reused across the app, extract it into a reusable widget:
  - Global scope → `shared/presentation/widgets`
  - Feature-specific scope → `features/<feature_name>/presentation/widgets`
- Use dart shorthands if possible to get cleaner code.

## Naming Convention

- **Files**: `snake_case` (e.g. `user_profile_page.dart`, `search_bloc.dart`)
- **Classes**: `PascalCase` (e.g. `UserProfileBloc`, `SearchRepository`)
- **Variables & functions**: `camelCase` (e.g. `userProfile`, `getUserData()`)
- **Bloc files**: `<feature>_bloc.dart`, `<feature>_event.dart`, `<feature>_state.dart`
- **Usecase classes**: name should describe the action, e.g. `GetUserProfileUsecase`, `SubmitLoginUsecase`
- **Repository interface**: `<Feature>Repository` (e.g. `AuthRepository`)
- **Repository implementation**: `<Feature>RepositoryImpl`
- **Datasource**: `<Feature>RemoteDataSource` / `<Feature>LocalDataSource`
- **Constants**: `SCREAMING_SNAKE_CASE` or `camelCase` static const, depending on existing project convention — follow what's already there.
- **Private members**: prefix with underscore (`_controller`, `_onSubmit()`)

## Commit Message Format

Follow Conventional Commits:

```
<type>(<scope>): <short description>
```

**Types:**

- `feat` — new feature
- `fix` — bug fix
- `refactor` — code change that neither fixes a bug nor adds a feature
- `style` — formatting only, no logic change
- `docs` — documentation only
- `test` — adding or updating tests
- `chore` — tooling, dependencies, config changes

**Examples:**

```
feat(search): add debounce to search input
fix(auth): handle 422 validation error on register
refactor(profile): extract header into reusable widget
chore(deps): update package_info_plus to 8.1.0
```

**Rules:**

- Use present tense ("add" not "added").
- Keep the description concise (max ~72 characters).
- Scope should match the feature/module name when applicable.
- One logical change per commit — avoid bundling unrelated changes.

## Testing & Validation

- Run the formatter before finishing.
- Run the analyzer and ensure there are no errors.
- Ensure the project compiles without errors.
- Add tests when business logic changes.

## Definition of Done

A task is considered complete when:

- The feature works according to requirements.
- No analyzer errors exist.
- No other features are broken.
- Changes are briefly explained at the end.

## Modification Rules

- Do not change the folder structure.
- Do not rename files or classes unless explicitly requested.
- Do not change the API contract.
- Do not remove existing code without a valid reason.
