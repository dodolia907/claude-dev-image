# claude-dev-image

Image for the Claude Code dev environment (Remote Control) that runs in each home cluster.
It holds Claude Code, kubectl, helm and git. The manifests are in dodolia907/k8s (`manifest/claude-dev/`).

- The image holds no credentials. Log in once in the Pod with `claude auth login`;
  the login is kept on the Pod's PVC.
- Do not set `ANTHROPIC_API_KEY` or `CLAUDE_CODE_OAUTH_TOKEN`. Remote Control does not accept them.
- Every version is pinned in the Dockerfile. Push a `vX.Y.Z` tag to build `ghcr.io/dodolia907/claude-dev:X.Y.Z`.

```
docker build -t claude-dev:test .
```
