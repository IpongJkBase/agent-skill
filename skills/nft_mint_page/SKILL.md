# NFT mint page reliability

## Serve metadata BscScan can parse

- Name metadata files without an extension so the path matches the contract baseURI exactly, such as /metadata/1 rather than /metadata/1.json.

- Add a _headers file on Cloudflare Pages that forces Content-Type application/json for every path under /metadata/* because extensionless files otherwise arrive with no Content-Type header and BscScan cannot parse them as JSON.

- Point the metadata image field at an HTTPS URL you control, such as the mint site itself, rather than an IPFS CID alone because public IPFS gateways returned 429 or timed out while only the uploader CDN served the file.

- Verify /metadata/1 and one high token id return valid JSON with the image field, a Content-Type of application/json, and an image URL that returns HTTP 200 before you call the metadata fixed.

- Treat a still generic BscScan placeholder as a BscScan re-index delay once the metadata checks pass, and say so plainly instead of changing the contract or redeploying the site again.

## Keep live pool reads working when an RPC fails

- Read pool numbers through a rotating list of at least five public BSC RPC endpoints, including the Binance dataseed family and publicnode, and move to the next endpoint on a non-JSON response or a 403.

- Retry the read automatically every few seconds across the rotation instead of stopping after the first endpoint fails.

- Show an explicit loading or error state when every endpoint fails, and never render empty pool bars that a visitor could read as zero mints.

- Compare the page numbers against an on-chain totalSupply read at a pinned block before you declare the page broken.

## Check the deployed page as a visitor sees it

- Confirm the deployed page serves as text/html before you treat a browser view-source or pretty-print display as a site error, and advise closing the tab or using an incognito window when the serve is correct.

- Set baseURI on chain, then call tokenURI for token 1 and confirm it returns the metadata URL before you report the fix as done.

- Record the contract address, the baseURI, the metadata URL for token 1, and the block of each check so the next reader can replay the verification.

## Verify the minted NFT id from the receipt

- Treat a simulation or preview next token id as a guess only and never report it as the minted id.

- Read the token id from the Transfer event in the mint receipt after the mint lands and report that id.

- Confirm ownership from the receipt or an on-chain owner read before you report the id as claimable or owned.

- Correct any earlier reported id from the receipt Transfer event and name the wallet that owns the simulated id when it belongs to someone else.

## Available connectors

- [Bscscan](~/workspace/custom-connectors/custom.bscscan/CONNECTOR.md) for reading contract state, tokenURI results, and transaction receipts on BSC.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [BscScan](https://bscscan.com/) for checking the token page, the Inventory tab, and whether the image has appeared after a metadata fix. Carry the contract address into the browser task and verify the image on the token page rather than trusting a cached view.

## Alternatives for better results

- Ship the mint page with static specs first and add live pool bars only after the rotating read layer is tested against a failing endpoint.

- Keep the metadata image on the same domain as the mint site so one deploy fixes both the page and the image.
