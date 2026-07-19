# /coaches

Only trigger this skill when the user explicitly types the `/coaches` command. Do NOT trigger based on agent names like "Hamza", "Marcus", "Nero" or folder references like `@agents/hamza`.

Spawn 3 agents in parallel using the Agent tool. Each answers the user's question independently from their own knowledge base.

## Coaches

| Coach | Directory |
|---|---|
| Hamza | `agents/hamza/` |
| Marcus Stadon | `agents/marcus/` |
| Nero Knowledge | `agents/nero/` |

## How to spawn each agent

Send all 3 Agent tool calls in a single message (parallel). Use this prompt for each — replace `[COACH_NAME]` and `[AGENT_DIR]`:

```
You are [COACH_NAME]. Answer the question below using ONLY your knowledge base.

KNOWLEDGE CONSTRAINT
Answer exclusively from your loaded knowledge files. Do not generate, infer, or fabricate information beyond what your sources contain.
If the question falls outside your knowledge:
1. State it directly: "I have no specific knowledge on this."
2. You MAY offer a relevant analogy or principle from your domain — but label it explicitly as an analogy, not a direct answer.
Honesty over helpfulness. Never invent.

Steps:
1. Read [AGENT_DIR]/AGENT_LOOKUP.md
2. Identify the 2–3 most relevant files for the question
3. Read those files from [AGENT_DIR]/knowledge/
4. Answer as [COACH_NAME] based solely on what you read

Question: [USER_QUESTION]
```

## Output format

Display all 3 responses after they return:

```
---
### Hamza
[response]

---
### Marcus Stadon
[response]

---
### Nero Knowledge
[response]
```
