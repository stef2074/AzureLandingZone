# ALZ-18 — Engineering report index implementation

**Approved** · Workflow C — Implementation · Report index standardization

## Preflight and objective

Standardize the engineering report index and apply it to [ALZ-18](README.md) in one documentation increment. Workflow C applies because this changes repository standards and creates permanent documentation for review.

The local `alz` sandbox ran Codex CLI 0.177.4 as `agent` with Git 2.47.3 and Python 3.14.11 in `/home/stef/Code/AzureLandingZone`. The active session allowed local reads and edits. Git inspection was read-only. No external access or infrastructure tooling was needed.

`git log -1 --oneline` confirmed `44715ae`. `git --no-optional-locks status -sb` confirmed `feature/ALZ-17-deploy-centralized-key-vault` with no tracked changes. Four ALZ-16 reports and `sbxenv.yaml` were already untracked. A pre-edit SHA-256 inventory covered those files and all six existing ALZ-17 reports.

## Complete documentation changes

| File | Action | Changes |
| --- | --- | --- |
| `AGENTS.md` | Modified | Section 11 requires a per-work-item index, tracking reference, ordered relative links, report metadata, dependencies, supersession history and maintenance on additions, renames, supersession or approved removal. It preserves descriptive filenames without numerical prefixes and requires joint review, approval and commit. Section 12 sets the index filename and lists it first in the example tree. |
| `docs/engineering-principles.md` | Modified | Extended Engineering Reports with the index location, reading order, links, metadata, dependencies, maintenance and owner approval before commit. |
| `docs/reports/ALZ-17/README.md` | Created | Added the Jira reference, workflow, seven ordered reports, dependencies, supersession notes and maintenance procedure. |
| `docs/reports/ALZ-17/report-index-implementation.md` | Created | Recorded this increment, its evidence, source hashes and outstanding review. |

The [index](README.md) and [implementation record](report-index-implementation.md) now reside in `docs/reports/ALZ-18/`.

## Index and consistency review

At the original indexing checkpoint, the analysis and plan explicitly record approval. The foundation review distinguishes authorization of C01–C07 from review of the results. The credential review records successful ARM reads. The local report distinguishes approved 2A from pending 2B review. The documentation review also records pending review. No report was renamed or replaced.

Both standards assign reading order to `README.md` and retain descriptive report filenames. The uppercase index filename is separate from the lowercase report naming rule. The unchanged `docs/project-instructions.md` delegates reporting details to both standards and requires owner approval, permanent retention and Jira references. The ALZ task completion summary setting and all other project-specific instructions remain intact.

## Original validation commands and results

Run from the repository root. The checksum manifest is temporary sandbox evidence.

- `git diff -- AGENTS.md docs/engineering-principles.md` showed only the requested 18 and 6 added lines respectively. Reviewed the complete additions and both new Markdown files.
- `git diff --check` passed. A separate Python check covered the untracked files, including whitespace, final newlines, table widths and relative link targets.
- `sha256sum -c /tmp/alz17-baseline.sha256` matched all 11 original files. `git status -sb -uall` showed only the four intended changes beyond the original untracked files.
- The following index check passed with seven unique reports in the requested order and no missing or extra entries.

```bash
python3 - <<'PY'
from pathlib import Path
import re
root = Path("docs/reports/ALZ-17")
index = root / "README.md"
names = "repository-analysis implementation-plan terraform-foundation-review credential-injection-review local-configuration-report documentation-review report-index-implementation"
expected = [name + ".md" for name in names.split()]
rows = [line for line in index.read_text().splitlines() if re.match(r"^\| \d", line)]
assert [int(row.split("|")[1]) for row in rows] == list(range(1, 8))
assert [re.search(r"\]\(([^)]+)\)", row)[1] for row in rows] == expected
assert [row.split("|")[-2].strip() for row in rows] == ["Approved"] * 6 + ["Pending project owner approval"]
assert set(expected) == {p.name for p in root.glob("*.md") if p != index}
for page, width in [(index, 7), (root / expected[-1], 4)]:
    body = page.read_text()
    assert body.endswith("\n") and all(s == s.rstrip() for s in body.splitlines())
    prose = re.sub(r"^```.*?^```$", "", body, flags=re.M | re.S)
    assert all(s.count("|") == width for s in prose.splitlines() if s.startswith("|"))
    for target in re.findall(r"\]\((?!https://)([^)]+)\)", prose):
        assert (root / target).is_file()
PY
```

## ChatGPT source synchronization

`sha256sum AGENTS.md docs/engineering-principles.md` produced the following values.

```text
60d0e2d620862d9c54eb31cccd12ae0e760a3a43ff3e664e4108e3b5c96f984a  AGENTS.md
af3314b60ef9e0fa740cc55bf84c5fbdc91bd5cbe7cf8a8ec0836f82dcd4ec31  docs/engineering-principles.md
```

## Deviations, assumptions and limitations

No scope deviations. Stage 4 classifications for supporting reviews reflect the implementation activity they support. Commit history alone does not establish owner approval. Jira and ChatGPT sources were neither queried nor updated. ALZ-16 indexing is deferred. Terraform provider and backend authentication and remote state access and ownership remain unverified. No infrastructure operations or Git writes were performed. Owner review was outstanding at that checkpoint.

## ChatGPT review and owner confirmation

ChatGPT reviewed the four indexing deliverables. As the owner reported, the index relied on historical review notes and missed approvals confirmed at later ChatGPT checkpoints. The owner confirmed approval of all six earlier reports.

Rows 1–2 now use “Approved” in place of “Owner approved”. Rows 3–6 use “Approved” for the foundation, credential injection, local configuration and documentation reviews. At that checkpoint, row 7 and this report were “Pending project owner approval”. The index introduction now identifies the source of approval status. Historical reports retain their original checkpoint evidence.

## Final correction validation

This authorized Workflow C correction used the same repository and branch with Git 2.47.3 and Python 3.14.11. The checks above were rerun for the corrected table and both edited pages.

- All seven reports appeared once in the original order. Six were approved and only this report awaited approval. Comparison with the pre-correction index confirmed unchanged links, descriptions, stages, increments, dependencies and maintenance instructions.
- All eight relative links in the two corrected pages resolved. A wider local check verified 139 relative link occurrences across the index and seven reports, including heading and line references. It excluded fenced examples, including the quoted diff in the documentation review. Some historical targets are untracked locally.
- `git diff --check` passed. Python separately verified whitespace, final newlines and table widths in both untracked pages.
- `git status -sb -uall` and a SHA-256 comparison of tracked and non-ignored untracked files showed changes only to the two ALZ-17 pages during correction. Both standards still match the previous implementation hashes above. The six historical reports, four untracked ALZ-16 files and untracked `sbxenv.yaml` were unchanged.

## Recommended commit contents

After project owner approval, include exactly the four files in **Complete documentation changes** together. Include the existing standards edits and both corrected ALZ-17 pages. Exclude ALZ-16, `sbxenv.yaml` and historical reports. No staging, commit, push, Jira update, Terraform execution or Increment 2C work occurred.
