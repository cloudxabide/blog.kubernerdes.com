# blog.kubernerdes.com

Source for [blog.kubernerdes.com](https://blog.kubernerdes.com): build logs and lessons learned
from the Kubernerdes homelab.

## Quick start

```bash
git clone --recurse-submodules git@github.com:cloudxabide/blog.kubernerdes.com.git
cd blog.kubernerdes.com
brew install hugo
hugo server -D                          # preview incl. drafts
hugo new posts/2027-01-my-post/index.md # new post (page bundle)
```

## Layout
- `content/posts/`: posts (one folder per post)
- `archetypes/posts.md`: front matter template
- `hugo.toml`: site config
- `themes/PaperMod`: theme (git submodule)
- `infra/`: OpenTofu for S3 + CloudFront + ACM + Route 53 + GitHub OIDC deploy role
- `.github/workflows/deploy.yml`: build and deploy on push to `main`

See [`WORKFLOW.md`](WORKFLOW.md) for writing, updating and unpublishing posts, and
[`infra/README.md`](infra/README.md) for the one-time AWS setup.
