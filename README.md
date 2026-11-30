# [Animal Lookup API](https://apiverve.com/marketplace/animallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Animal Lookup finds a species by common or scientific name and returns its English names, taxonomy from kingdom to genus and IUCN conservation status. Paid plans add maximum recorded lifespan, adult mass and length, gestation or incubation, litter or clutch size, weaning, sexual maturity, activity cycle, home range and population density. Covers about 8,600 species: over 5,300 mammals plus birds, reptiles, amphibians and fish.

The Animal Lookup API provides a simple, reliable way to integrate animal lookup functionality into your applications. Built for developers who need production-ready animal lookup capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/animallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/animallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/animallookup)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.AnimalLookup)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-animallookup/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_animallookup)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/animallookup)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_animallookup)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callAnimalLookupAPI() {
    try {
        const params = new URLSearchParams({
            name: 'lion'
        });

        const response = await fetch(`https://api.apiverve.com/v1/animallookup?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callAnimalLookupAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/animallookup?name=lion" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/animallookup
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/animallookup) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.AnimalLookup
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.AnimalLookup) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-animallookup
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-animallookup/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_animallookup
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_animallookup) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/animallookup
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/animallookup) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_animallookup
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_animallookup) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:animallookup-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/animallookup-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Animal Lookup API](https://apiverve.com/marketplace/animallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/animallookup](https://docs.apiverve.com/ref/animallookup)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Animal Lookup API is commonly used for:

- **Web Applications** - Add animal lookup features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with animal lookup capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Animal Lookup API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "lion",
    "totalMatches": 28,
    "count": 3,
    "animals": [
      {
        "commonName": "Lion",
        "scientificName": "Panthera leo",
        "otherNames": [
          "African Lion",
          "Asiatic lion"
        ],
        "taxonomy": {
          "kingdom": "Animalia",
          "phylum": "Chordata",
          "class": "Mammalia",
          "order": "Carnivora",
          "family": "Felidae",
          "genus": "Panthera"
        },
        "conservationStatus": "Vulnerable",
        "conservationCode": "VU",
        "traits": {
          "adultBodyMassKg": 159,
          "adultBodyMassG": 158624,
          "headBodyLengthCm": 184,
          "birthWeightG": 1300,
          "gestationDays": 109,
          "incubationDays": null,
          "litterSize": 3,
          "littersPerYear": 1,
          "clutchSize": null,
          "clutchesPerYear": null,
          "weaningAgeDays": 198,
          "sexualMaturityDays": 1095,
          "diet": "carnivore",
          "activityCycle": "nocturnal",
          "habitatLayer": "ground",
          "homeRangeKm2": 55.2,
          "populationDensityPerKm2": 0.11,
          "socialGroupSize": null,
          "geographicRangeKm2": 11237685
        },
        "lifespan": {
          "maxYears": 28,
          "recordedIn": "captivity",
          "dataQuality": "acceptable"
        },
        "wikidataId": "Q140"
      },
      {
        "commonName": "California sea lion",
        "scientificName": "Zalophus californianus",
        "otherNames": [],
        "taxonomy": {
          "kingdom": "Animalia",
          "phylum": "Chordata",
          "class": "Mammalia",
          "order": "Carnivora",
          "family": "Otariidae",
          "genus": "Zalophus"
        },
        "conservationStatus": "Least Concern",
        "conservationCode": "LC",
        "traits": {
          "adultBodyMassKg": 137,
          "adultBodyMassG": 137195,
          "headBodyLengthCm": 202,
          "birthWeightG": 7000,
          "gestationDays": 259,
          "incubationDays": null,
          "litterSize": 1.2,
          "littersPerYear": 0.5,
          "clutchSize": null,
          "clutchesPerYear": null,
          "weaningAgeDays": 315,
          "sexualMaturityDays": 1095,
          "diet": "omnivore",
          "activityCycle": "mixed",
          "habitatLayer": "ground",
          "homeRangeKm2": null,
          "populationDensityPerKm2": 0.5,
          "socialGroupSize": null,
          "geographicRangeKm2": null
        },
        "lifespan": {
          "maxYears": 35.7,
          "recordedIn": "captivity",
          "dataQuality": "high"
        },
        "wikidataId": "Q379732"
      },
      {
        "commonName": "Southern sea lion",
        "scientificName": "Otaria flavescens",
        "otherNames": [
          "South American sea lion"
        ],
        "taxonomy": {
          "kingdom": "Animalia",
          "phylum": "Chordata",
          "class": "Mammalia",
          "order": "Carnivora",
          "family": "Otariidae",
          "genus": "Otaria"
        },
        "conservationStatus": null,
        "conservationCode": null,
        "traits": {
          "adultBodyMassKg": 194,
          "adultBodyMassG": 193671,
          "headBodyLengthCm": 211,
          "birthWeightG": 12500,
          "gestationDays": 357,
          "incubationDays": null,
          "litterSize": 1,
          "littersPerYear": 1,
          "clutchSize": null,
          "clutchesPerYear": null,
          "weaningAgeDays": 365,
          "sexualMaturityDays": 1461,
          "diet": "omnivore",
          "activityCycle": null,
          "habitatLayer": "ground",
          "homeRangeKm2": null,
          "populationDensityPerKm2": null,
          "socialGroupSize": null,
          "geographicRangeKm2": null
        },
        "lifespan": {
          "maxYears": 29,
          "recordedIn": "captivity",
          "dataQuality": "acceptable"
        },
        "wikidataId": "Q333649"
      }
    ]
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [Animal Lookup API](https://apiverve.com/marketplace/animallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
