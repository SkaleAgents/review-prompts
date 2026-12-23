# SkaleAgents review prompts

Checklists and copyable prompts for a review you run in your own AI assistant: Kubernetes single points of failure, public databases, open ingress rules, IAM wildcards, container privilege, dependency CVEs, and repeatable review notes.

These files mirror the free resources at https://skaleagents.com/resources. The site is canonical. If a file here differs from the page, the page is right.

Each file has a checklist and a prompt. Paste the prompt into your assistant with the files you want reviewed. Where it helps, the prompt also names the SkaleAgents MCP tool or the `npx -y @skaleagents/swarm scan` command that checks the same files by rule.

## Resources

- [AI workload cost and latency review](resources/ai-workload-cost-latency-review.md): A checklist for the infrastructure and request settings behind a jump in token spend or latency on an AI feature.
- [App and infrastructure review checklist](resources/app-and-infra-review-checklist.md): One reusable checklist for the files a change touches in an app repository: infrastructure, CI, dependencies, and committed secrets.
- [Container privilege review](resources/container-privilege-review.md): A checklist for pods, Compose files, and Dockerfiles that run with more privilege than the process needs.
- [Dependency CVE scan](resources/dependency-cve-scan.md): A checklist and prompt for finding known vulnerabilities (CVEs) in the exact package versions your lockfiles pin.
- [Kubernetes single point of failure review](resources/kubernetes-single-point-of-failure-review.md): A checklist and prompt for an AI review of a Kubernetes deployment config: one replica, no disruption budget, no spread, no readiness probe, one database or load balancer.
- [Kubernetes SPOF check: linter or AI review](resources/kubernetes-spof-linter-or-ai-review.md): What kube-score, Polaris and KubeLinter already check for single points of failure in Kubernetes manifests, and what an AI review adds on top of them.
- [Open ingress rule review](resources/open-ingress-rule-review.md): A checklist for catching a 0.0.0.0/0 ingress rule in a Terraform change before it merges.
- [Pre-deploy reliability review](resources/pre-deploy-reliability-review.md): A checklist that asks one question before a deploy: if any single component fails, does the service keep serving traffic?
- [Public database review](resources/public-database-review.md): A checklist for finding every path that makes a database reachable from the internet in a deploy change.
- [Public exposure review](resources/public-exposure-review.md): A checklist for Terraform, security groups, and buckets that are reachable from the internet.
- [Repeatable review notes](resources/repeatable-review-notes.md): A checklist for making infrastructure review notes the same on every run, so a recheck shows what is new, fixed, or unchanged.
- [Single replica review](resources/single-replica-review.md): A checklist for finding the deploy settings that turn one failed replica into a full outage.
- [Wildcard IAM review](resources/wildcard-iam-review.md): A checklist for IAM, resource policies, and roles that grant more than the job needs.

## Related

- SkaleAgents: https://skaleagents.com
- MCP server and CLI: https://github.com/SkaleAgents/mcp-server
