enum NoticeCategory {
  classes,
  exams,
  general;

  static NoticeCategory fromRaw(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final category in NoticeCategory.values) {
      if (category.name == normalized) {
        return category;
      }
    }
    return NoticeCategory.general;
  }

  String get translationKey => 'notices.categories.$name';
}
