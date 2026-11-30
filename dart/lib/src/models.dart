/// Response models for the Animal Lookup API.

/// API Response wrapper.
class AnimallookupResponse {
  final String status;
  final dynamic error;
  final AnimallookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  AnimallookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory AnimallookupResponse.fromJson(Map<String, dynamic> json) => AnimallookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? AnimallookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Animal Lookup API.

class AnimallookupData {
  String? query;
  num? totalMatches;
  num? count;
  List<AnimallookupDataAnimalsItem>? animals;

  AnimallookupData({
    this.query,
    this.totalMatches,
    this.count,
    this.animals,
  });

  factory AnimallookupData.fromJson(Map<String, dynamic> json) => AnimallookupData(
      query: json['query'],
      totalMatches: json['totalMatches'],
      count: json['count'],
      animals: (json['animals'] as List?)?.map((e) => AnimallookupDataAnimalsItem.fromJson(e)).toList(),
    );
}

class AnimallookupDataAnimalsItem {
  String? commonName;
  String? scientificName;
  List<String>? otherNames;
  AnimallookupDataAnimalsItemTaxonomy? taxonomy;
  String? conservationStatus;
  String? conservationCode;
  AnimallookupDataAnimalsItemTraits? traits;
  AnimallookupDataAnimalsItemLifespan? lifespan;
  String? wikidataId;

  AnimallookupDataAnimalsItem({
    this.commonName,
    this.scientificName,
    this.otherNames,
    this.taxonomy,
    this.conservationStatus,
    this.conservationCode,
    this.traits,
    this.lifespan,
    this.wikidataId,
  });

  factory AnimallookupDataAnimalsItem.fromJson(Map<String, dynamic> json) => AnimallookupDataAnimalsItem(
      commonName: json['commonName'],
      scientificName: json['scientificName'],
      otherNames: (json['otherNames'] as List?)?.cast<String>(),
      taxonomy: json['taxonomy'] != null ? AnimallookupDataAnimalsItemTaxonomy.fromJson(json['taxonomy']) : null,
      conservationStatus: json['conservationStatus'],
      conservationCode: json['conservationCode'],
      traits: json['traits'] != null ? AnimallookupDataAnimalsItemTraits.fromJson(json['traits']) : null,
      lifespan: json['lifespan'] != null ? AnimallookupDataAnimalsItemLifespan.fromJson(json['lifespan']) : null,
      wikidataId: json['wikidataId'],
    );
}

class AnimallookupDataAnimalsItemTaxonomy {
  String? kingdom;
  String? phylum;
  String? classValue;
  String? order;
  String? family;
  String? genus;

  AnimallookupDataAnimalsItemTaxonomy({
    this.kingdom,
    this.phylum,
    this.classValue,
    this.order,
    this.family,
    this.genus,
  });

  factory AnimallookupDataAnimalsItemTaxonomy.fromJson(Map<String, dynamic> json) => AnimallookupDataAnimalsItemTaxonomy(
      kingdom: json['kingdom'],
      phylum: json['phylum'],
      classValue: json['class'],
      order: json['order'],
      family: json['family'],
      genus: json['genus'],
    );
}

class AnimallookupDataAnimalsItemTraits {
  num? adultBodyMassKg;
  num? adultBodyMassG;
  num? headBodyLengthCm;
  num? birthWeightG;
  num? gestationDays;
  dynamic incubationDays;
  num? litterSize;
  num? littersPerYear;
  dynamic clutchSize;
  dynamic clutchesPerYear;
  num? weaningAgeDays;
  num? sexualMaturityDays;
  String? diet;
  String? activityCycle;
  String? habitatLayer;
  num? homeRangeKm2;
  num? populationDensityPerKm2;
  dynamic socialGroupSize;
  num? geographicRangeKm2;

  AnimallookupDataAnimalsItemTraits({
    this.adultBodyMassKg,
    this.adultBodyMassG,
    this.headBodyLengthCm,
    this.birthWeightG,
    this.gestationDays,
    this.incubationDays,
    this.litterSize,
    this.littersPerYear,
    this.clutchSize,
    this.clutchesPerYear,
    this.weaningAgeDays,
    this.sexualMaturityDays,
    this.diet,
    this.activityCycle,
    this.habitatLayer,
    this.homeRangeKm2,
    this.populationDensityPerKm2,
    this.socialGroupSize,
    this.geographicRangeKm2,
  });

  factory AnimallookupDataAnimalsItemTraits.fromJson(Map<String, dynamic> json) => AnimallookupDataAnimalsItemTraits(
      adultBodyMassKg: json['adultBodyMassKg'],
      adultBodyMassG: json['adultBodyMassG'],
      headBodyLengthCm: json['headBodyLengthCm'],
      birthWeightG: json['birthWeightG'],
      gestationDays: json['gestationDays'],
      incubationDays: json['incubationDays'],
      litterSize: json['litterSize'],
      littersPerYear: json['littersPerYear'],
      clutchSize: json['clutchSize'],
      clutchesPerYear: json['clutchesPerYear'],
      weaningAgeDays: json['weaningAgeDays'],
      sexualMaturityDays: json['sexualMaturityDays'],
      diet: json['diet'],
      activityCycle: json['activityCycle'],
      habitatLayer: json['habitatLayer'],
      homeRangeKm2: json['homeRangeKm2'],
      populationDensityPerKm2: json['populationDensityPerKm2'],
      socialGroupSize: json['socialGroupSize'],
      geographicRangeKm2: json['geographicRangeKm2'],
    );
}

class AnimallookupDataAnimalsItemLifespan {
  num? maxYears;
  String? recordedIn;
  String? dataQuality;

  AnimallookupDataAnimalsItemLifespan({
    this.maxYears,
    this.recordedIn,
    this.dataQuality,
  });

  factory AnimallookupDataAnimalsItemLifespan.fromJson(Map<String, dynamic> json) => AnimallookupDataAnimalsItemLifespan(
      maxYears: json['maxYears'],
      recordedIn: json['recordedIn'],
      dataQuality: json['dataQuality'],
    );
}

class AnimallookupRequest {
  String name;
  int? limit;

  AnimallookupRequest({
    required this.name,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      'name': name,
      if (limit != null) 'limit': limit,
    };
}
