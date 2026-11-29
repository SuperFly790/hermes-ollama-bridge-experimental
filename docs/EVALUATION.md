# Evaluation and compatibility

## Existing observations (operator-reported, not controlled comparisons)

| Test | Result | Limit |
| --- | --- | --- |
| Real Ollama/Qwen 3.5:9B probe (rc.2) | 8/8 | No tools |
| Synthetic stress probe (rc.2) | 9/9 | Synthetic inputs |
| Hermes v0.22.5 CLI dialogue at 65,536 context | 30/30 completed turns; 3 recalled identifiers | Not an independent replication |
| Real model history condensation | 196.6 s for one reported event | Not a median or comparative speed measurement |
| Earlier sandbox long JSON | 15,851 prompt tokens; 91.55 s | Different revision, not comparable |
| Hermes v0.23.5 | Not tested | No compatibility claim |

The underlying raw device logs are not public. No billing savings, speedup or safe automated recovery has been demonstrated.

## Proposed paired experiment (not yet executed)

1. Use a dedicated non-production Windows account, a clean Hermes test profile, and the same Ollama version, exact model digest, context size, generation limit and seed where supported. Record versions and device configuration.
2. Compare direct native Ollama /api/chat requests against equivalent bridge /v1/chat/completions requests. Disable tools, spill and network-enabled tool names. Use synthetic non-sensitive prompts.
3. Predefine short, medium and long histories; include recall of identifiers AND their semantic relationships, conflicting facts and exact output checks. Repeat each condition at least five times, alternate order and report cold versus warm runs separately.
4. Record prompt_eval_count, eval_count, total latency, completion status and exact-match results. Report medians, spread, failures and any truncation. Never infer billing savings from estimated tokens.
5. In a separate isolated Hermes v0.23.5 CLI profile, test normal response, interrupted stream, upstream failure and resumed session; explicitly inspect error attribution and incomplete turns. Do not enable auto-failover. Production Gateway and state-changing tool replay remain outside this test.

Publish aggregate results and reproducible synthetic fixtures only; exclude real prompts, session data, credentials and machine-specific paths.
