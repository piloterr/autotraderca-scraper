<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotraderca-scraper"><img src="images/banner.png" alt="AutoTrader.ca Scraper API by Piloterr – scrape AutoTrader.ca data as JSON" width="100%"></a>
</p>

# AutoTrader.ca Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotraderca-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr AutoTrader.ca Scraper API** lets you extract public data from AutoTrader.ca as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **AutoTrader.ca Ad API** — Get one AutoTrader.ca car offer from its URL, with price, mileage, specifications, description, photos and seller, for pricing or inventory data.
- **AutoTrader.ca Search API** — List used and new cars from AutoTrader.ca by make or search URL, with price, mileage, city and dealer, to follow the Canadian car market.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [AutoTrader.ca Ad API](#autotraderca-ad-api) | `/v2/autotraderca/ad` | 100 | Get one AutoTrader.ca car offer from its URL, with price, mileage, specifications, description, photos and seller, for pricing or inventory data. |
| [AutoTrader.ca Search API](#autotraderca-search-api) | `/v2/autotraderca/search` | 100 | List used and new cars from AutoTrader.ca by make or search URL, with price, mileage, city and dealer, to follow the Canadian car market. |

## Table of contents

- [How it works](#how-it-works)
- [AutoTrader.ca Ad API](#autotraderca-ad-api)
- [AutoTrader.ca Search API](#autotraderca-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotraderca-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## AutoTrader.ca Ad API

Get one AutoTrader.ca car offer from its URL, with price, mileage, specifications, description, photos and seller, for pricing or inventory data.

`GET | POST https://api.piloterr.com/v2/autotraderca/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an AutoTrader.ca offer, with /offers/ in its path, such as a url value returned by AutoTrader.ca Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autotraderca/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.autotrader.ca/offers/toyota-rav4-xle-awd-fully-certified-with-warranty-gasoline-blue-cat_ma70gr201439va3714tr11876-6be7d3d5-d41f-499b-9249-ee12bc95915c",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutotraderCaAd = {
  id?: string;
  url?: string;
  fuel?: string;
  make?: string;
  name?: string;
  year?: number;
  color?: string;
  doors?: number;
  image?: string;
  model?: string;
  power?: unknown;
  price?: number;
  seats?: number;
  images?: string[];
  owners?: number;
  mileage?: number;
  location?: string;
  body_type?: string;
  condition?: string;
  posted_at?: string;
  drivetrain?: string;
  description?: string;
  seller_name?: string;
  seller_type?: string;
  seller_phone?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.autotrader.ca/offers/toyota-rav4-xle-awd-fully-certified-with-warranty-gasoline-blue-cat_ma70gr201439va3714tr11876-6be7d3d5-d41f-499b-9249-ee12bc95915c",
});

const response = await fetch(`https://api.piloterr.com/v2/autotraderca/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutotraderCaAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autotraderca/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.autotrader.ca/offers/toyota-rav4-xle-awd-fully-certified-with-warranty-gasoline-blue-cat_ma70gr201439va3714tr11876-6be7d3d5-d41f-499b-9249-ee12bc95915c"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "7e68f150-8b4a-485b-9eab-cd00d933fcf4",
  "url": "https://www.autotrader.ca/offers/subaru-forester-premier-gasoline-black-cat_ma67gr201384mt9958tr15022-7e68f150-8b4a-485b-9eab-cd00d933fcf4",
  "fuel": "Gasoline",
  "make": "Subaru",
  "name": "2026 Subaru Forester 2.5",
  "year": 2026,
  "color": "Black",
  "doors": 4,
  "image": "https://prod.pictures.autoscout24.net/listing-images/7e68f150-8b4a-485b-9eab-cd00d933fcf4_88896086-af78-4d63-8644-d1749520f6c1.jpg/1280x9…",
  "model": "Forester",
  "power": null,
  "price": 46715,
  "seats": null,
  "images": [
    "https://prod.pictures.autoscout24.net/listing-images/7e68f150-8b4a-485b-9eab-cd00d933fcf4_88896086-af78-4d63-8644-d1749520f6c1.jpg/1280x9…",
    "https://prod.pictures.autoscout24.net/listing-images/7e68f150-8b4a-485b-9eab-cd00d933fcf4_9dbf702a-644a-497b-86a4-4da4a709fad7.jpg/1280x9…"
  ],
  "owners": null,
  "mileage": 10,
  "location": "Lethbridge, AB",
  "body_type": "Others",
  "condition": "New",
  "posted_at": "2026-11-13",
  "drivetrain": "All Wheel Drive",
  "description": "Experience the perfect combination of comfort, capability, and premium technology with the 2026 Subaru Forester Premier. As one of the to…",
  "seller_name": "example",
  "seller_type": "dealer",
  "seller_phone": "403-907-0864"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Identifier of the listing. |
| `url` | string | URL of the offer. |
| `fuel` | string | Fuel category. |
| `make` | string | Manufacturer. |
| `name` | string | Title of the offer, such as 2014 Toyota RAV4. |
| `year` | integer | Model year. |
| `color` | string | Exterior colour. |
| `doors` | integer | Number of doors. |
| `image` | string | URL of the first photo. |
| `model` | string | Model name. |
| `power` | null | Engine power in horsepower, or null. |
| `price` | integer | Asking price in Canadian dollars. |
| `seats` | number | Number of seats, or null. |
| `images` | string[] | URLs of all the photos. |
| `owners` | number | Number of previous owners, or null. |
| `mileage` | integer | Odometer reading in kilometres. |
| `location` | string | City and province code. |
| `body_type` | string | Body style as classed by the site. |
| `condition` | string | Vehicle category given by the site, such as New or Used. |
| `posted_at` | string | Date the listing was created, YYYY-MM-DD. |
| `drivetrain` | string | Driven wheels, such as All Wheel Drive. |
| `description` | string | Seller description as plain text, with line breaks. |
| `seller_name` | string | Company name of the seller, when given. |
| `seller_type` | string | Kind of seller, such as dealer. |
| `seller_phone` | string | Phone number published with the offer, or null. |

## AutoTrader.ca Search API

List used and new cars from AutoTrader.ca by make or search URL, with price, mileage, city and dealer, to follow the Canadian car market.

`GET | POST https://api.piloterr.com/v2/autotraderca/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A make name, or an AutoTrader.ca search page URL, used as given with its filters and page number. A keyword is read as a make only; use a URL for a model. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autotraderca/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "subaru",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutotraderCaSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    make?: string;
    name?: string;
    year?: number;
    image?: string;
    model?: string;
    price?: number;
    mileage?: number;
    location?: string;
    seller_name?: string;
    seller_type?: string;
    transmission?: string;
    price_display?: string;
    mileage_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "subaru",
});

const response = await fetch(`https://api.piloterr.com/v2/autotraderca/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutotraderCaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autotraderca/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "subaru"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "7e68f150-8b4a-485b-9eab-cd00d933fcf4",
      "url": "https://www.autotrader.ca/offers/subaru-forester-premier-gasoline-black-cat_ma67gr201384mt9958tr15022-7e68f150-8b4a-485b-9eab-cd00d933fcf4",
      "fuel": "Gasoline",
      "make": "Subaru",
      "name": "2026 Subaru Forester 2.5",
      "year": 2026,
      "image": "https://prod.pictures.autoscout24.net/listing-images/7e68f150-8b4a-485b-9eab-cd00d933fcf4_88896086-af78-4d63-8644-d1749520f6c1.jpg/250x18…",
      "model": "Forester",
      "price": 46715,
      "mileage": 10,
      "location": "Lethbridge, AB",
      "seller_name": "example",
      "seller_type": "dealer",
      "transmission": "Automatic",
      "price_display": "$ 46,715",
      "mileage_display": "10 km"
    },
    {
      "id": "6583f43c-902c-4d05-9f58-714c6c53ce81",
      "url": "https://www.autotrader.ca/offers/subaru-wrx-sport-6-speed-manual-rear-view-camera-sunroof-gasoline-white-cat_ma67gr202628va3799mt14974tr4…",
      "fuel": "Gasoline",
      "make": "Subaru",
      "name": "2021 Subaru WRX 2.0",
      "year": 2021,
      "image": "https://prod.pictures.autoscout24.net/listing-images/6583f43c-902c-4d05-9f58-714c6c53ce81_8f314962-d4b2-4884-b9ba-35acb1ad5e1b.jpg/250x18…",
      "model": "WRX",
      "price": 27693,
      "mileage": 42093,
      "location": "Concord, ON",
      "seller_name": "example",
      "seller_type": "dealer",
      "transmission": "Manual",
      "price_display": "$ 27,693",
      "mileage_display": "42,093 km"
    }
  ],
  "pagination": {
    "next": "https://www.autotrader.ca/cars/subaru?page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 200,
    "total_results": 13515
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, name, url, price, price_display, location, image, year, make, model, mileage, mileage_display, fuel, transmission, seller_name and sel |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].make` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].model` | string |  |
| `results[].price` | integer |  |
| `results[].mileage` | integer |  |
| `results[].location` | string |  |
| `results[].seller_name` | string |  |
| `results[].seller_type` | string |  |
| `results[].transmission` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page (listings on this page), total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — AutoTrader.ca plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autotraderca-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape AutoTrader.ca?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/autotraderca/ad` **100**, `/v2/autotraderca/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=autotraderca-scraper) for plans.

### What data does the AutoTrader.ca API return?

Each endpoint returns structured JSON: **AutoTrader.ca Ad** — `id`, `url`, `fuel`, `make`, `name`, `year`; **AutoTrader.ca Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].make`, `results[].name`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autotraderca-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotraderca-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotraderca-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotraderca-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>AutoTrader.ca is a trademark of its respective owner. This repository is not affiliated with or endorsed by AutoTrader.ca. Examples are released under the MIT license.</sub>
