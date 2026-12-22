# Token distribution pages

## Stop a double send

- Disable the send button while a batch is sending and keep it disabled until the batch confirms on chain.

- Treat a second press of the send button as a second send and never let it start while the first send is still running.

- Record each confirmed batch before you start the next one so a refresh or a retry never resends a batch that already landed.

- Check the on chain result of a batch before you report it as sent.

## Check the remaining balance against the remaining total

- Compare the wallet balance with the amount still unsent and never with the full list total after a partial send.

- Approve only the remaining total when a resume needs a new approval.

- Recount the remaining total after each batch and show sent, remaining, and balance together before the next batch.

## Size batches by measured gas and RPC ceilings

- Measure the gas of one small batch on the chain you use and keep every batch below the chain gas limit.

- Keep the number of calls in one batch below the RPC ceiling for that chain.

- Never accept a large batch size from the user without checking it against the measured gas and the RPC ceiling first.

- Split a list that is too large into more batches instead of raising the batch size past a measured ceiling.

- Use the measured GIWA numbers as the starting point on that chain, where a batch of 400 first time transfers cost about 12.09M gas and failed above the about 10M limit, while 150 transfers cost about 4.55M gas and passed, and where the RPC rejects batches above about 450 calls.

## Verify each batch before you report it

- Read the on chain result of every batch and report how many recipients were paid and how much is still remaining.

- Build the resume page from the remaining list only and never rebuild it from the full list after a partial send.

- Keep the sender wallet, the token, and the per recipient amount fixed across resume batches unless the user changes them.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer a dry run that lists the batches and the totals before any send when the recipient list is large.

- Send the smallest batch first on a new chain and use its measured gas to size the rest.
