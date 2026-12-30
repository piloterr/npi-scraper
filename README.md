<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=npi-scraper"><img src="images/banner.png" alt="NPI Scraper API by Piloterr – scrape NPI data as JSON" width="100%"></a>
</p>

# NPI Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=npi-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr NPI Scraper API** lets you extract public data from NPI as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **NPI Provider API** — Fetch one NPPES provider or organization by 10-digit NPI or provider-view URL, including addresses and taxonomies.
- **NPI Search API** — Search the US NPPES registry by person, organization or 10-digit NPI and get provider names, addresses, phones and taxonomies.

Use it for lead generation, CRM enrichment, market mapping, investment research or job market analytics.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [NPI Provider API](#npi-provider-api) | `/v2/npi/provider` | 100 | Fetch one NPPES provider or organization by 10-digit NPI or provider-view URL, including addresses and taxonomies. |
| [NPI Search API](#npi-search-api) | `/v2/npi/search` | 100 | Search the US NPPES registry by person, organization or 10-digit NPI and get provider names, addresses, phones and taxonomies. |

## Table of contents

- [How it works](#how-it-works)
- [NPI Provider API](#npi-provider-api)
- [NPI Search API](#npi-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=npi-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## NPI Provider API

Fetch one NPPES provider or organization by 10-digit NPI or provider-view URL, including addresses and taxonomies.

`GET | POST https://api.piloterr.com/v2/npi/provider` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. A 10-digit NPI, or a provider-view URL from the NPI Registry. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/npi/provider",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "1154392231",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type NpiProvider = {
  npi?: string;
  sex?: unknown;
  url?: string;
  city?: string;
  name?: string;
  phone?: string;
  state?: string;
  status?: string;
  address?: string;
  taxonomy?: string;
  addresses?: {
    city?: string;
    type?: string;
    line1?: string;
    phone?: string;
    state?: string;
    country?: string;
    purpose?: string;
    postal_code?: string;
    country_code?: string;
  }[];
  last_name?: unknown;
  credential?: unknown;
  first_name?: unknown;
  taxonomies?: {
    code?: string;
    group?: unknown;
    state?: string;
    license?: string;
    primary?: boolean;
    description?: string;
  }[];
  identifiers?: unknown[];
  middle_name?: unknown;
  name_prefix?: unknown;
  name_suffix?: unknown;
  other_names?: {
    code?: string;
    name?: string;
    type?: string;
    credential?: unknown;
  }[];
  postal_code?: string;
  last_updated?: string;
  taxonomy_code?: string;
  sole_proprietor?: unknown;
  enumeration_date?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "1154392231",
});

const response = await fetch(`https://api.piloterr.com/v2/npi/provider?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as NpiProvider;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/npi/provider
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "1154392231"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "npi": "1154392231",
  "sex": null,
  "url": "https://npiregistry.cms.hhs.gov/provider-view/1154392231",
  "city": "PHOENIX",
  "name": "MAYO CLINIC ARIZONA",
  "phone": "example",
  "state": "AZ",
  "status": "A",
  "address": "5777 E MAYO BLVD",
  "taxonomy": "General Acute Care Hospital",
  "addresses": [
    {
      "city": "PHOENIX",
      "type": "DOM",
      "line1": "5777 E MAYO BLVD",
      "phone": "example",
      "state": "AZ",
      "country": "United States",
      "purpose": "MAILING",
      "postal_code": "850544502",
      "country_code": "US"
    },
    {
      "city": "PHOENIX",
      "type": "DOM",
      "line1": "5777 E MAYO BLVD",
      "phone": "example",
      "state": "AZ",
      "country": "United States",
      "purpose": "LOCATION",
      "postal_code": "850544502",
      "country_code": "US"
    }
  ],
  "last_name": null,
  "credential": null,
  "first_name": null,
  "taxonomies": [
    {
      "code": "282N00000X",
      "group": null,
      "state": "AZ",
      "license": "H2027",
      "primary": true,
      "description": "General Acute Care Hospital"
    }
  ],
  "identifiers": [],
  "middle_name": null,
  "name_prefix": null,
  "name_suffix": null,
  "other_names": [
    {
      "code": "3",
      "name": "MAYO CLINIC HOSPITAL",
      "type": "Doing Business As",
      "credential": null
    }
  ],
  "postal_code": "850544502",
  "last_updated": "2026-04-16",
  "taxonomy_code": "282N00000X",
  "sole_proprietor": null,
  "enumeration_date": "2006-01-27"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `npi` | string | 10-digit National Provider Identifier |
| `sex` | null | Sex code sent by the registry |
| `url` | string | Registry page of the record |
| `city` | string | City |
| `name` | string | Display name |
| `phone` | string | Practice location phone |
| `state` | string | State |
| `status` | string | Registry status code |
| `address` | string | Practice location street |
| `taxonomy` | string | Primary taxonomy description |
| `addresses[]` | object[] | Addresses: purpose, type, line1, city, state, postal_code, country_code, country, phone |
| `addresses[].city` | string |  |
| `addresses[].type` | string |  |
| `addresses[].line1` | string |  |
| `addresses[].phone` | string |  |
| `addresses[].state` | string |  |
| `addresses[].country` | string |  |
| `addresses[].purpose` | string |  |
| `addresses[].postal_code` | string |  |
| `addresses[].country_code` | string |  |
| `last_name` | null | Last name, null for an organization |
| `credential` | null | Credential |
| `first_name` | null | First name, null for an organization |
| `taxonomies[]` | object[] | Taxonomies: code, description, license, state, primary, group |
| `taxonomies[].code` | string |  |

## NPI Search API

Search the US NPPES registry by person, organization or 10-digit NPI and get provider names, addresses, phones and taxonomies.

`GET | POST https://api.piloterr.com/v2/npi/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Free text, a 10-digit NPI or an NPPES search URL. Text is read as a person name, or as an organization name with enumeration_type NPI-2. Ignored as text when first_name, last_name or organization_name is set. |
| `first_name` | string | — | First name of an individual provider. |
| `last_name` | string | — | Last name of an individual provider. |
| `organization_name` | string | — | Name of an organization. |
| `city` | string | — | City of the provider. |
| `state` | string | — | Two-letter state code. Narrows a search: it cannot be used alone. Any other value returns 400. |
| `postal_code` | string | — | Postal code of the provider. |
| `taxonomy` | string | — | Taxonomy description (specialty). |
| `enumeration_type` | string | — | NPI-1 for individuals, NPI-2 for organizations. Narrows a search: it cannot be used alone. |
| `page` | number | — | Page number, starting at 1. Defaults to 1. |
| `limit` | number | — | Results per page, from 1 to 200. Defaults to 10. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/npi/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Mayo Clinic",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type NpiSearch = {
  results?: {
    npi?: string;
    url?: string;
    city?: string;
    name?: string;
    phone?: string;
    state?: string;
    status?: string;
    address?: string;
    taxonomy?: string;
    last_name?: unknown;
    credential?: unknown;
    first_name?: unknown;
    middle_name?: unknown;
    postal_code?: string;
    taxonomy_code?: string;
    enumeration_date?: string;
    enumeration_type?: string;
    organization_name?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "Mayo Clinic",
});

const response = await fetch(`https://api.piloterr.com/v2/npi/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as NpiSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/npi/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Mayo Clinic"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "npi": "1881018208",
      "url": "https://npiregistry.cms.hhs.gov/provider-view/1881018208",
      "city": "ROCHESTER",
      "name": "MAYO CLINIC",
      "phone": "example",
      "state": "MN",
      "status": "A",
      "address": "200 1ST ST SW",
      "taxonomy": "Clinic/Center, Multi-Specialty",
      "last_name": null,
      "credential": null,
      "first_name": null,
      "middle_name": null,
      "postal_code": "559050001",
      "taxonomy_code": "261QM1300X",
      "enumeration_date": "2014-02-05",
      "enumeration_type": "NPI-2",
      "organization_name": "MAYO CLINIC"
    },
    {
      "npi": "1538568928",
      "url": "https://npiregistry.cms.hhs.gov/provider-view/1538568928",
      "city": "ROCHESTER",
      "name": "MAYO CLINIC",
      "phone": "example",
      "state": "MN",
      "status": "A",
      "address": "200 1ST ST SW",
      "taxonomy": "Clinic/Center, Multi-Specialty",
      "last_name": null,
      "credential": null,
      "first_name": null,
      "middle_name": null,
      "postal_code": "559050001",
      "taxonomy_code": "261QM1300X",
      "enumeration_date": "2014-08-21",
      "enumeration_type": "NPI-2",
      "organization_name": "MAYO CLINIC"
    }
  ],
  "pagination": {
    "next": "https://npiregistry.cms.hhs.gov/search?organization_name=Mayo+Clinic&page=2&limit=2",
    "page": 1,
    "per_page": 2,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Provider records: npi, enumeration_type, name, first_name, middle_name, last_name, organization_name, credential, status, taxonomy, taxonomy_code, address, city |
| `results[].npi` | string |  |
| `results[].url` | string |  |
| `results[].city` | string |  |
| `results[].name` | string |  |
| `results[].phone` | string |  |
| `results[].state` | string |  |
| `results[].status` | string |  |
| `results[].address` | string |  |
| `results[].taxonomy` | string |  |
| `results[].last_name` | null |  |
| `results[].credential` | null |  |
| `results[].first_name` | null |  |
| `results[].middle_name` | null |  |
| `results[].postal_code` | string |  |
| `results[].taxonomy_code` | string |  |
| `results[].enumeration_date` | string |  |
| `results[].enumeration_type` | string |  |
| `results[].organization_name` | string |  |
| `pagination` | object | page, per_page, next (registry search URL when the page is full, else null), total_results and total_pages (always null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Provider | Search |
|---|---|---|
| cURL (Bash) | [`provider`](examples/curl/provider.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`provider`](examples/php/provider.php) | [`search`](examples/php/search.php) |
| C# | [`provider`](examples/csharp/Provider.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`provider`](examples/go/provider.go) | [`search`](examples/go/search.go) |
| Java | [`provider`](examples/java/ProviderExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`provider`](examples/ruby/provider.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`provider`](examples/nodejs/provider.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Lead generation** — Build target account lists from public company data.
- **CRM enrichment** — Keep firmographics, websites and descriptions up to date.
- **Market mapping** — Map competitors and segments across countries and industries.
- **Investment research** — Screen companies, funding and signals for deal flow.
- **Job market analytics** — Track hiring, roles and salaries where available.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — NPI plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=npi-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape NPI?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/npi/provider` **100**, `/v2/npi/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=npi-scraper) for plans.

### What data does the NPI API return?

Each endpoint returns structured JSON: **NPI Provider** — `npi`, `sex`, `url`, `city`, `name`, `phone`; **NPI Search** — `results[]`, `results[].npi`, `results[].url`, `results[].city`, `results[].name`, `results[].phone`.

### How do I paginate NPI results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [Capterra Scraper API](https://github.com/piloterr/capterra-scraper)
- [ClearedJobs Scraper API](https://github.com/piloterr/clearedjobs-scraper)
- [Company Database Scraper API](https://github.com/piloterr/company-data-api)
- [Crunchbase Scraper API](https://github.com/piloterr/crunchbase-scraper)
- [Europages Scraper API](https://github.com/piloterr/europages-scraper)
- [Fiverr Scraper API](https://github.com/piloterr/fiverr-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=npi-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=npi-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=npi-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=npi-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>NPI is a trademark of its respective owner. This repository is not affiliated with or endorsed by NPI. Examples are released under the MIT license.</sub>
