using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.AnimalLookup
{
    /// <summary>
    /// Query options for the Animal Lookup API
    /// </summary>
    public class AnimalLookupQueryOptions
    {
        /// <summary>
        /// Common or scientific name, e.g. lion, grey wolf or Panthera leo
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// Maximum animals to return (1-25). Free plans get up to 3
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
