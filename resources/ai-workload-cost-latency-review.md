<!-- Mirror of https://skaleagents.com/resources/ai-workload-cost-latency-review . The site is canonical. -->

# AI workload cost and latency review

A checklist for the infrastructure and request settings behind a jump in token spend or latency on an AI feature.

Token usage or p95 latency on an AI feature jumped after a release, and you want to find which setting changed.

## What you should get

A short list of the compute, capacity, and request settings that inflate cost or latency, each with the line to check.

## Checklist

- A container behind the model call has no CPU or memory request, or no memory limit, so it competes with its neighbours.
- The workload runs one replica with no autoscaler, so a burst of calls queues.
- Compute is sized for a peak that utilization data does not show, or has never been compared with utilization.
- Read from the code you paste: the full conversation history is resent on every turn.
- Read from the code you paste: retrieved context has no cap and no relevance threshold.
- Read from the code you paste: retries have no cap, and the call has no timeout.
- Read from the code you paste: a large model handles a step a small one passes, and prompt caching is off where the provider offers it.
- Tokens per user action and p95 latency are measured separately for the provider and for your own code.

## AI workload cost and latency review

Review the AI feature I paste for what could inflate token use or latency.

Use only the code and infrastructure files I give you. Keep two lists apart:
1. Infrastructure: resource requests and limits, replicas and autoscaling, compute sizing.
2. Request code: history handling, retrieved context size, retries and timeouts, model choice, caching.

For each finding:
- Quote the file and the line.
- Say which of cost or latency it affects, and why.
- Give one change and the number to watch after it ships.

If I did not paste the prompt-building code, say so in list 2 and ask for it. Do not guess token counts. Skip findings you cannot point at in the text.

If the SkaleAgents MCP server is connected, call scan_iac with focus set to reliability or cost for list 1. The scanner reads infrastructure files only, not application code. If it is not connected, run: npx -y @skaleagents/swarm scan --changed

## Related resources

- [Single replica review](https://skaleagents.com/resources/single-replica-review.md)
- [Pre-deploy reliability review](https://skaleagents.com/resources/pre-deploy-reliability-review.md)
- [Container privilege review](https://skaleagents.com/resources/container-privilege-review.md)

The HTML page is https://skaleagents.com/resources/ai-workload-cost-latency-review. Use Actions there to copy the prompt or open it in an assistant.
