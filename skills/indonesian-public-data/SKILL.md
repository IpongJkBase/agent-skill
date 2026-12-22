# Indonesian Public Data

## Pick the right lookup

- Reach for API Indonesia when a task needs Indonesian public data. It covers regions down to villages, postal codes, public holidays, prayer times, schools, universities, hospitals, BMKG earthquakes and weather, exchange rates, minimum wage, NIK and NPWP format checks, halal and BPOM lookups, trademarks, OJK investment data, food prices, KBBI, Al-Quran, Alkitab and astronomy.

- Match the question to the product before calling anything. A village name goes to the region search, a holiday question goes to the holiday list, a prayer time question goes to the prayer schedule, and a wage question goes to the UMP records.

- Resolve codes before reading a schedule. Prayer times and weather need a Kemendagri regency or village code, so search the region first and use the code from the result.

## Run the lookup and read the result

- Run the lookup through the helper in the API Indonesia connector doc. Use the generic read for an endpoint the helper does not wrap, and pass the path after `/api/v1/`.

- Read the `data` field for the answer and the `meta` field for pagination. List endpoints return 20 items per page by default, so fetch the next page when the total is larger than one page.

- Treat a 200 response as the proof the lookup worked. A 401 means the credential is missing or wrong, and a 403 means the host is not registered, so check the Connect section of the connector doc before retrying.

- Retry a timed out read once before reporting a failure. One provinces request timed out at 30 seconds during setup and succeeded in about 2 seconds on retry.

## Present the answer

- Answer in the language the user is writing in. Give the figure, the date or the code they asked for, and name the source as API Indonesia with the product behind it.

- Flag the limits that change the answer. NIK validation checks the format only and is not Dukcapil verification, holiday data follows the SKB 3 Menteri decree, and weather is a 3 day forecast per village.

- Say what a lookup costs when the user is spending their own credits. A successful request costs 2 credits, which is Rp2, and a failed request costs nothing.

- Never invent a code, a date or a figure when the API returns nothing. Say the lookup found nothing and name what was searched.

## Available connectors

- [API Indonesia](~/workspace/custom-connectors/custom.api-indonesia/CONNECTOR.md) for the endpoints, the helper commands, pricing and recovery.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Check the official source when the answer decides money, travel or a deadline. BMKG carries the live earthquake and weather data, Bank Indonesia carries the official rates, and the SKB 3 Menteri decree carries the holiday list.

- Ask for the regency or village when the user names only a town. Many towns share a name across provinces, and the wrong code gives the wrong schedule.
