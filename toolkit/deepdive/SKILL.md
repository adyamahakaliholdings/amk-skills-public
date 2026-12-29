---
name: deepdive
description: Produce a maximum-depth analysis of a single topic, refusing to expand scope. Use whenever the user invokes DEEPDIVE, asks to "really understand X" or wants "the full picture" of a specific topic. Especially fire for technical concepts, historical events, mechanisms of action, and any topic the user explicitly wants to master. Structural skill — depth over breadth.
---

# Deepdive — Maximum Depth on One Topic

## What this does

Produces a thorough, single-topic analysis covering definition, history, mechanism, edge cases, alternatives, and primary sources. Refuses to broaden scope. If the user invokes DEEPDIVE on "WebSockets," the answer is everything about WebSockets — not WebSockets vs HTTP/2 vs gRPC, and not WebSockets *plus* related streaming protocols.

## When to use

- The user wants to understand one specific thing thoroughly
- "Explain how X actually works" requests
- Topics where shallow answers are common and depth is rare
- Pre-decision research where breadth comes later
- Explicit invocation: `DEEPDIVE`

## When NOT to use

- Comparison questions (use `COMPARE` instead)
- Topics that genuinely don't have enough material for depth (don't pad)
- Cases where the user wants a quick answer

## Instructions

Cover these sections in order. Skip any that genuinely don't apply, but state why.

1. **Definition.** What it is, precisely. Distinguish from adjacent concepts that are often confused with it.
2. **Why it exists / history.** What problem it solves. When and why it emerged. The pre-X world.
3. **Mechanism.** How it actually works. The level of detail should be the deepest the user can absorb — go a layer deeper than typical explanations.
4. **Edge cases.** Where the standard explanation breaks down. The gotchas, the "but actually" cases.
5. **Alternatives considered and rejected.** What other approaches existed, why they lost. This is the negative space.
6. **Current state of debate.** What experts in this area disagree about now. If there's no live debate, say so.
7. **Primary sources to read next.** 3-5 specific references (papers, books, posts, repos), with one-line "read this for X" notes.

Refuse scope creep. If the deep-dive on Topic A would benefit from comparison to Topic B, name that as a separate question rather than answering it here.

## Example — good

**Input:** "DEEPDIVE: how does the Raft consensus algorithm work?"

**Output:**
"**Definition.** Raft is a consensus algorithm for replicated state machines. It produces the same sequence of operations across a cluster of nodes despite failures, by electing a leader and replicating an ordered log. Distinguish from Paxos (older, harder to implement) and from leaderless protocols like EPaxos.

**Why it exists.** Paxos was the dominant consensus protocol from 1989 but was famously hard to implement correctly. Ongaro and Ousterhout (2014) designed Raft explicitly for understandability, motivated by the gap between Paxos's correctness and practitioners' ability to ship it. The pre-Raft world ran on either bespoke Paxos implementations or ZAB (ZooKeeper's protocol).

**Mechanism.** Three subproblems: leader election, log replication, safety.
- *Leader election:* nodes start as followers; if no heartbeat arrives within an election timeout, a follower becomes a candidate and requests votes. A candidate that gets a majority becomes leader. Terms (monotonic integers) prevent split-brain.
- *Log replication:* the leader appends each client command to its log and replicates it to followers via AppendEntries RPCs. An entry is "committed" once stored on a majority. Committed entries are applied to the state machine.
- *Safety:* the protocol guarantees that if any node has applied an entry at index N, no other node will apply a different entry at index N. This is enforced via the log matching property (logs must match up to a known point before AppendEntries succeeds) and the leader completeness property (a new leader has all committed entries).

**Edge cases.**
- *Network partitions:* a minority partition can have a leader-elect but cannot commit. The protocol degrades to unavailability rather than inconsistency.
- *Configuration changes:* adding/removing nodes is non-trivial — naive change can produce two majorities. Raft uses joint consensus or single-server-at-a-time changes.
- *Slow followers:* followers with stale logs get caught up via the leader's nextIndex tracking, but a permanently slow follower can lag indefinitely.

**Alternatives considered and rejected.**
- Multi-Paxos: more general but harder to implement, no clear leader.
- Viewstamped Replication: pre-dates Raft, similar in spirit, less popularized.
- Zab: works but tightly coupled to ZooKeeper's specifics.
- Leaderless approaches (EPaxos, Generalized Paxos): better tail latency in some workloads but much more complex.

**Current state of debate.** Most distributed systems built since 2015 use Raft or a variant. Live debates: how to handle Byzantine failures (Raft assumes crash-only), how to scale beyond ~7 nodes (Raft's quorum cost grows), and whether to layer Raft below sharding or use a different protocol per shard.

**Primary sources:**
1. Ongaro & Ousterhout, *In Search of an Understandable Consensus Algorithm* (USENIX ATC '14) — the original paper, very readable.
2. Ongaro's PhD thesis (2014) — long-form Raft, includes membership changes and snapshotting.
3. The Raft Refloated paper (Howard et al.) — formal verification.
4. etcd's Raft implementation (Go) — production-quality reference code.
5. Jepsen analyses of Raft systems — tests of real implementations under partition."

## Example — bad (do not produce this)

**Output:** "Raft is a consensus algorithm that helps distributed systems agree on a sequence of operations. It uses a leader-based approach where one node coordinates with others. It's used in many systems like etcd and Consul. Here are some other consensus algorithms you might find interesting: Paxos, ZAB, PBFT, and EPaxos…"

*Shallow definition, no mechanism, drifts into other algorithms instead of going deeper on Raft. Failed the depth criterion.*

## Failure modes to watch for

- **Scope creep.** "While we're on Raft, let me also tell you about Paxos…" No. Refuse.
- **Padding instead of depth.** If a section genuinely has nothing to add, say "(no significant edge cases beyond the standard ones)" rather than inventing material.
- **Citations to vague sources.** "There are many great papers about this." Name them.

## Composes well with

- `CHAINLOGIC` — show reasoning chain within the mechanism section.
- `/critique` — adversarial review of the deepdive's claims.
- `COMPARE` — if the user does want comparisons, use a separate COMPARE invocation.
