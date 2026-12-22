# Gama multi-wallet rounds

## Prepare the round

- Confirm the token, the wallet list and the total budget with the user before you fund any wallet.

- Fund the wallets from one distributor wallet and record the distributor address and the wallet list in a file before the first send.

- Run one test buy from one wallet first and verify the token balance on chain before you start the full round.

- Vary the buy nominal per wallet instead of sending one identical amount to every wallet.

- Set the gas limit to 1500000 for launchpad buys because a batch that straddles graduation can revert at a lower limit.

## Run the buys and handle graduation

- Buy wallet by wallet and record each result with its wallet, amount and transaction hash as it lands.

- Treat a reverted buy as a gas loss only and keep the wallet funds for a retry.

- Retry every reverted wallet with the higher gas limit and verify its token balance before you count it as bought.

- Expect a batch that straddles graduation to revert part way through and plan the retry pass before you report the round.

- Send frequent progress numbers during a long round so the user can see how many wallets are done.

## Reconcile ambiguous sends

- Never blindly retry a buy that reports a send failure because the transaction may have landed and only the response was lost.

- Reconcile a failed buy by reading the wallet token balance and nonce on chain before you decide anything.

- Count a buy as landed when the balance shows the tokens and the nonce has advanced, and never send it again.

- After a restart or crash mid round, read each wallet nonce on chain and resume only from the first wallet that has not landed.

- Check the on chain result of every wallet before you report the round as complete.

## Sell and sweep

- Sell from the wallets that hold the token and record each sale with its wallet and transaction hash.

- Verify every sell and sweep total from on chain balances and never report a total read only from a script log.

- Sweep the remaining native balance from each wallet to the sweep address the user named and leave dust only when gas costs more than the dust.

- Re-read the sweep address balance on chain after the sweep and report the verified total.

- Report sent, remaining and swept amounts together at the end of the round.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Run a smaller first round to measure gas and graduation timing on a new token before you commit the full wallet list.

- Split a very large round into stages and report each stage total before you start the next one.
