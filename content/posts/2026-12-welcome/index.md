---
title: "Welcome to the Kubernerdes Blog"
date: 2026-12-25T09:00:00-06:00
draft: false
summary: "What this blog is for, what you'll find here, and how the posts get made."
tags: ["meta", "homelab", "claude-code"]
categories: ["meta"]
---

Welcome! This is the companion blog to the Kubernerdes homelab. The [docs site](https://docs.homelab.kubernerdes.com)
covers *what the lab is*. This blog covers *how it got that way*: the decisions, the dead ends, and
the fixes that worked.

## What you'll find here

- **Kubernetes**: EKS Anywhere, K3s, RKE2, and the plumbing around them (networking, storage, GitOps).
- **SUSE and Rancher**: Rancher Manager, SUSE Linux Micro, NeuVector, and friends.
- **AWS**: multi-account setups, Route 53 delegation, and hybrid patterns linking the lab to the cloud.
- **AI at the edge**: Ollama, vLLM, and generative AI on NVIDIA Jetson hardware.
- **Automation**: Ansible, OpenTofu, and the scripts that keep everything reproducible.

## How the posts get made

Most of this work happens while pairing with [Claude Code](https://claude.com/claude-code) in the terminal.
A typical post comes out of a real session: we build something, keep notes, and then turn those
notes into a write-up. I review and edit every post before it's published, and I keep the commands
and configs real. If something here doesn't work for you, please
[open an issue](https://github.com/cloudxabide/blog.kubernerdes.com/issues).

## How this site is built

Nothing fancy, and it's all in the [repo](https://github.com/cloudxabide/blog.kubernerdes.com):

1. Posts are plain Markdown, built with [Hugo](https://gohugo.io) and the PaperMod theme.
2. A GitHub Actions workflow builds the site on every push to `main`.
3. The output is synced to a private S3 bucket and served through CloudFront. The workflow
   authenticates with GitHub OIDC, so no long-lived AWS keys are stored anywhere.
4. Infrastructure is defined with OpenTofu in the `infra/` directory.

Thanks for reading. More soon.
