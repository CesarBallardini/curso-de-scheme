# A copy of Hoot on GitHub

Guile Hoot is developed on Codeberg, at <https://codeberg.org/spritely/hoot>. The course pins
release 0.9.0 (tag `v0.9.0`). GitHub cannot fork a repository hosted elsewhere, so the copy at
<https://github.com/CesarBallardini/hoot> is made by pushing Codeberg's branches and tags into an
empty GitHub repository. Hoot's release tarballs are at
<https://files.spritely.institute/releases/guile-hoot>, and its bug reports go to
<https://codeberg.org/spritely/hoot/issues>.

## Making the copy

```bash
# 1. Create the empty repository on GitHub, with a description that names its origin.
gh repo create CesarBallardini/hoot --public --description "Copy of https://codeberg.org/spritely/hoot (Guile Hoot)"

# 2. Take a complete copy of the Codeberg repository, in a folder outside the course.
git clone --mirror https://codeberg.org/spritely/hoot.git /c/Users/cesar/cesar/github/CesarBallardini/hoot-mirror.git

# 3. Push every branch and tag to GitHub.
cd /c/Users/cesar/cesar/github/CesarBallardini/hoot-mirror.git
git push https://github.com/CesarBallardini/hoot.git 'refs/heads/*:refs/heads/*' 'refs/tags/*:refs/tags/*'
```

Step 3 names the branches and tags instead of using `git push --mirror`. A full mirror also
holds Codeberg's pull-request refs, which GitHub refuses.

## The course's fixes

The course builds Hoot from this copy. Branch `fix/course-patches` starts at `v0.9.0` and holds
one commit per bug the course fixes, each with a Conventional Commits message that shows the bug
with an example and says what the fix does. The course builds from an annotated tag of that
branch, `course-0.9.0-N`: `hoot/Dockerfile` names the tag (`HOOT_TAG`), its commit
(`HOOT_COMMIT`) and the sha256 of GitHub's archive of that commit (`HOOT_SHA256`), downloads the
archive, checks it and builds Hoot from it. `hoot/hoot.lock.json` records the same three values.
The Dockerfile's opening comment lists the fixes, and checklist tests `n` to `z` of
`tests/hoot/runner-checklist.hoot.test.ts` guard them.

| Tag | Commit | Fixes |
|---|---|---|
| `course-0.9.0-1` | `15649b4abf9c8976240a1052ae9e38a9230c9527` | 13 |

Clone the copy once:

```bash
git clone https://github.com/CesarBallardini/hoot.git /c/Users/cesar/cesar/github/CesarBallardini/hoot
cd /c/Users/cesar/cesar/github/CesarBallardini/hoot
git remote add upstream https://codeberg.org/spritely/hoot.git
```

### Adding a fix

1. Write the fix as a new commit on top of the branch. The library sources the course compiles
   are under `lib/hoot/` (`numbers.scm`, `read.scm`, `write.scm`, `primitive-eval.scm`, …).

   ```bash
   git checkout fix/course-patches
   # edit lib/hoot/<file>.scm
   git add -A
   git commit -e -m "fix(<area>): <what it fixes>"
   ```

2. Tag the new commit with the next number and push both:

   ```bash
   git tag -a course-0.9.0-2 -m "Hoot 0.9.0 with the course's fixes, 2"
   git push origin fix/course-patches course-0.9.0-2
   ```

3. Take the commit and the checksum of its archive:

   ```bash
   git rev-parse course-0.9.0-2^{commit}
   curl -fsSL https://github.com/CesarBallardini/hoot/archive/<commit>.tar.gz | sha256sum
   ```

4. In the course, set `HOOT_TAG`, `HOOT_COMMIT` and `HOOT_SHA256` in `hoot/Dockerfile`, add the
   fix to the list in its opening comment and to the table above, add a checklist test, and run
   `make hoot` (it builds the new image and rewrites `hoot/hoot.lock.json`), then
   `make unit-hoot`, `make test` and `make racket`.

Earlier tags stay in the copy, so an older build of the course can still be reproduced.

## Catching up with Codeberg

Go back to the mirror folder, fetch, and push again:

```bash
cd /c/Users/cesar/cesar/github/CesarBallardini/hoot-mirror.git
git fetch --prune
git push https://github.com/CesarBallardini/hoot.git 'refs/heads/*:refs/heads/*' 'refs/tags/*:refs/tags/*'
```

## Notes

- **Licence:** the copy keeps Hoot's licence files, and they must stay. Check them before
  publishing changes.
- **Origin:** GitHub does not show the copy as linked to Codeberg; the repository description
  is what tells readers where it came from.
- **Never rewrite the branch or move a tag** the course has used: the course pins the commit
  and the checksum of its archive, and a rewritten history would break older builds.
