# Day-to-day workflow

Publishing = merging to `main`. GitHub Actions builds the site, syncs it to S3, and clears the
CloudFront cache. Expect the change to be live in about 2 minutes.

## Write a new post

```bash
cd ~/Developer/Repositories/Personal/cloudxabide/blog.kubernerdes.com
git checkout main && git pull --recurse-submodules
git checkout -b post/<slug>

hugo new posts/2027-01-<slug>/index.md     # creates a draft from archetypes/posts.md
hugo server -D                             # live preview at http://localhost:1313 (drafts shown)
```

1. Write in `content/posts/2027-01-<slug>/index.md`. Put screenshots and diagrams in the same
   folder and link them relatively: `![Rack diagram](rack.png)`.
2. Fill in `summary`, `tags` (reuse the list in `CLAUDE.md`), and `series` if it's a multi-part build.
3. When it's ready, set `draft: false` and check that `date` is the publish time you want. A
   future-dated post won't appear until a build runs after that date.
4. Run `hugo --minify`. It must finish with no warnings or errors.
5. Commit, push, open a PR, and merge:

   ```bash
   git add content/posts/2027-01-<slug>
   git commit -m "post: <title>"
   git push -u origin post/<slug>
   gh pr create --fill && gh pr merge --squash --delete-branch
   ```

### With Claude

At the end of a working session, ask something like *"Draft a blog post about what we just did"*.
Claude creates the bundle as a **draft** on a branch, using real commands and configs from the
session. You review and edit it, flip `draft: false`, and merge.

## Update an existing post

```bash
git checkout main && git pull
git checkout -b update/<slug>
hugo server -D
```

1. Edit `content/posts/<folder>/index.md` directly.
2. **Don't change the folder name or `title`-derived URL.** Links and search results point at it.
   If you must rename, add the old path so it keeps working:

   ```yaml
   aliases: ["/posts/2026-12-old-name/"]
   ```

3. For a meaningful change (a fix, a new version, a corrected command), add a dated note at the
   top so readers know what changed:

   ```markdown
   > **Update 2027-02-10:** EKS Anywhere 0.22 changed the flag to `--foo`. Commands below are updated.
   ```

   Typo fixes don't need a note.
4. Leave `date` alone. "Updated" on the post comes from the last git commit automatically. To
   set it by hand, add `lastmod: 2027-02-10`.
5. Commit, push, PR, merge, same as a new post (`git commit -m "update: <title> — <what changed>"`).

## Unpublish a post

- Temporarily: set `draft: true` and merge.
- Permanently: delete the folder and merge. The deploy's `s3 sync --delete` removes it from the
  site. Consider an `aliases` entry on a related post so the old URL doesn't 404.

## Housekeeping

- **Theme update:** `git submodule update --remote themes/PaperMod`, preview, then commit.
- **Hugo update:** `brew upgrade hugo`, then bump `HUGO_VERSION` in `.github/workflows/deploy.yml`
  to match.
- **Deploy failed?** Check `gh run list` / `gh run view --log-failed`. The post is in git either way.
  Fix and re-merge, or re-run with `gh workflow run "Deploy blog"`.
