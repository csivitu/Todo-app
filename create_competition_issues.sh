#!/usr/bin/env bash
set -euo pipefail

# Creates competition issues (1 easy, 2 medium, 4 hard) using GitHub CLI.
# Requires: gh (authenticated), run from inside the repo.

REPO="$(gh repo view --json nameWithOwner -q .nameWithOwner 2>/dev/null || true)"
if [[ -z "${REPO}" ]]; then
  echo "Not in a gh repo. Set REPO manually (owner/name) via --repo or cd into the repo."
  exit 1
fi

echo "Creating issues in ${REPO}..."
exit 0
# Ensure difficulty labels exist (no-op if already present)
gh label create easy \
  --color 2EA043 \
  --description "Easy difficulty" \
  --repo "$REPO" 2>/dev/null || true

gh label create medium \
  --color FBCA04 \
  --description "Medium difficulty" \
  --repo "$REPO" 2>/dev/null || true

gh label create hard \
  --color D73A49 \
  --description "Hard difficulty" \
  --repo "$REPO" 2>/dev/null || true

#
# Create issues
#

# 1) Easy (1)
gh issue create --repo "$REPO" \
  --title "Render todos with LazyColumn instead of Column" \
  --body $'Replace Column/todos.forEach with LazyColumn + items for scalable list rendering. Keep row UI and callbacks unchanged.' \
  --label "easy"

# 2) Medium (2)
gh issue create --repo "$REPO" \
  --title "Use ToDoViewModel in MainActivity; remove Activity-owned state" \
  --body $'Obtain ToDoViewModel in MainActivity, observe LiveData/Flow for todos, wire UI callbacks (add/toggle/delete) to the ViewModel, and remove Activity-local MutableLiveData and duplicated methods.' \
  --label "medium"

# 3) Medium (2)
gh issue create --repo "$REPO" \
  --title "Add add-todo dialog (title/description + validation) instead of auto-add" \
  --body $'Show dialog on FAB: title (required), description (optional). Validate non-empty title, disable confirm until valid, and create via ViewModel.' \
  --label "medium"

# 4) Hard (5)
gh issue create --repo "$REPO" \
  --title "Persist todos with Room and repository" \
  --body $'Add Room entity/DAO/Database. Implement repository. Update ViewModel to use repository (suspend/Flow). App restarts retain todos.' \
  --label "hard"

# 5) Hard (5)
gh issue create --repo "$REPO" \
  --title "Edit: Compose UI/UX (open edit from row, dialog form, validation)" \
  --body $'Enable editing from each row. Show dialog with title/description fields, inline errors, confirm/cancel actions, and proper focus/IME handling.' \
  --label "hard"

# 6) Hard (5)
gh issue create --repo "$REPO" \
  --title "Edit: ViewModel/business rules (draft state, dirty checking, save/apply logic)" \
  --body $'Introduce edit draft state in ViewModel, perform dirty checking/validation, and produce effects for save/cancel. Ensure state restoration on rotation.' \
  --label "hard"

# 7) Hard (5)
gh issue create --repo "$REPO" \
  --title "Implement full CRUD from ViewModel; UI only dispatches intents" \
  --body $'Centralize Create/Read/Update/Delete logic inside ToDoViewModel. Expose a single observable list (LiveData/Flow). UI must call ViewModel intents only (e.g., onAdd(title, desc), onToggle(id), onEdit(id, fields), onDelete(id)), with no data mutations in Activity/Composables. Add or fix VM methods (addNewToDo, updateToDo, toggleCompletionStatus, deleteToDo) and ensure all UI paths are wired to these. Remove any duplicated Activity state and verify state survives configuration changes.' \
  --label "hard"

echo "Done."


