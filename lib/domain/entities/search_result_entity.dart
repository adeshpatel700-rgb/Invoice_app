enum SearchResultType { client, invoice }

class SearchResultEntity {
  const SearchResultEntity({
    required this.type,
    required this.id,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final SearchResultType type;
  final String id;
  final String title;
  final String subtitle;
  final String? trailing;
}
