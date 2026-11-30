Animal Lookup API
============

Animal Lookup finds a species by common or scientific name and returns its English names, taxonomy from kingdom to genus and IUCN conservation status. Paid plans add maximum recorded lifespan, adult mass and length, gestation or incubation, litter or clutch size, weaning, sexual maturity, activity cycle, home range and population density. Covers about 8,600 species: over 5,300 mammals plus birds, reptiles, amphibians and fish.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.AnimalLookup.svg)](https://www.nuget.org/packages/APIVerve.API.AnimalLookup)

This is a .NET wrapper for the [Animal Lookup API](https://apiverve.com/marketplace/animallookup?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.AnimalLookup
```

Using the Package Manager:
```
nuget install APIVerve.API.AnimalLookup
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.AnimalLookup
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.AnimalLookup"
5. Click on the APIVerve.API.AnimalLookup package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Animal Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.AnimalLookup;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new AnimalLookupQueryOptions {
            Name = "lion",
            Limit = 10
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The Animal Lookup API documentation is found here: [https://docs.apiverve.com/ref/animallookup](https://docs.apiverve.com/ref/animallookup?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Animal Lookup API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.AnimalLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new AnimalLookupQueryOptions {
            Name = "lion",
            Limit = 10
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.AnimalLookup;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new AnimalLookupQueryOptions {
            Name = "lion",
            Limit = 10
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.AnimalLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");

        var queryOptions = new AnimalLookupQueryOptions {
            Name = "lion",
            Limit = 10
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.AnimalLookup;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new AnimalLookupQueryOptions {
            Name = "lion",
            Limit = 10
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new AnimalLookupQueryOptions {
    Name = "lion",
    Limit = 10
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new AnimalLookupQueryOptions {
    Name = "lion",
    Limit = 10
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new AnimalLookupQueryOptions {
    Name = "lion",
    Limit = 10
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new AnimalLookupQueryOptions {
    Name = "lion",
    Limit = 10
};

using (var apiClient = new AnimalLookupAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
```

---

## Example Response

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

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
