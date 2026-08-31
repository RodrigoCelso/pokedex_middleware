class PokemonSummary {
  final int id;
  final String name;
  final String spriteUrl;

  PokemonSummary._internal(this.id, this.name, this.spriteUrl);

  factory PokemonSummary.fromListEntry(Map<String, dynamic> json) {
    return PokemonSummary._internal(
      json['id'] as int,
      json['name'] as String,
      json['spriteUrl'] as String,
    );
  }
}

class PokemonStat {
  final String name;
  final int baseStat;

  PokemonStat._internal(this.name, this.baseStat);
}

class PokemonDetail {
  final int id;
  final String name;
  final String spriteUrl;
  final List<String> types;
  final List<PokemonStat> stats;

  PokemonDetail._internal(
    this.id,
    this.name,
    this.spriteUrl,
    this.types,
    this.stats,
  );

  factory PokemonDetail.fromJson(Map<String, dynamic> json) {
    return PokemonDetail._internal(
      json['id'] as int,
      json['name'] as String,
      json['spriteUrl'] as String,
      json['types'] as List<String>,
      json['stats'] as List<PokemonStat>,
    );
  }
}
