declare module '@apiverve/animallookup' {
  export interface animallookupOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface animallookupResponse {
    status: string;
    error: string | null;
    data: AnimalLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface AnimalLookupData {
      query:        null | string;
      totalMatches: number | null;
      count:        number | null;
      animals:      Animal[];
  }
  
  interface Animal {
      commonName:         null | string;
      scientificName:     null | string;
      otherNames:         (null | string)[];
      taxonomy:           Taxonomy;
      conservationStatus: null | string;
      conservationCode:   null | string;
      traits:             Traits;
      lifespan:           Lifespan;
      wikidataID:         null | string;
  }
  
  interface Lifespan {
      maxYears:    number | null;
      recordedIn:  null | string;
      dataQuality: null | string;
  }
  
  interface Taxonomy {
      kingdom: null | string;
      phylum:  null | string;
      class:   null | string;
      order:   null | string;
      family:  null | string;
      genus:   null | string;
  }
  
  interface Traits {
      adultBodyMassKg:         number | null;
      adultBodyMassG:          number | null;
      headBodyLengthCM:        number | null;
      birthWeightG:            number | null;
      gestationDays:           number | null;
      incubationDays:          null;
      litterSize:              number | null;
      littersPerYear:          number | null;
      clutchSize:              null;
      clutchesPerYear:         null;
      weaningAgeDays:          number | null;
      sexualMaturityDays:      number | null;
      diet:                    null | string;
      activityCycle:           null | string;
      habitatLayer:            null | string;
      homeRangeKm2:            number | null;
      populationDensityPerKm2: number | null;
      socialGroupSize:         null;
      geographicRangeKm2:      number | null;
  }

  export default class animallookupWrapper {
    constructor(options: animallookupOptions);

    execute(callback: (error: any, data: animallookupResponse | null) => void): Promise<animallookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: animallookupResponse | null) => void): Promise<animallookupResponse>;
    execute(query?: Record<string, any>): Promise<animallookupResponse>;
  }
}
