// AutoTrader.ca Ad API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node ad.mjs

const params = new URLSearchParams({
  "query": "https://www.autotrader.ca/offers/subaru-wrx-2017-subaru-wrx-awd-2-0l-turbocharged-boxer-engine-pure-driving-thrill-gasoline-grey-cat_ma67gr202628va3799mt14974-675f890e-065b-4135-9899-e2e0991a6fa1",
});

const response = await fetch(`https://api.piloterr.com/v2/autotraderca/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
