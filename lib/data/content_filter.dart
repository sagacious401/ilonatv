/// Keeps titles with adult-sounding names off the home rows and search.
///
/// TMDB's own "adult" flag only covers pornography; mainstream titles such as
/// "Sex Education" are not flagged, so their names are checked here too.
/// A word matches at the start of any word in the title, so "sex" also
/// catches "Sexy" but not "Sussex". Add or remove words in [kBlockedWords].
const kBlockedWords = [
  'sex',
  'seks',
  'porn',
  'porno',
  'xxx',
  'erotic',
  'erotik',
  'erotica',
  'nude',
  'nudist',
  'naked',
  'çıplak',
  'cinsel',
  'şehvet',
  'playboy',
  'orgy',
  'orgasm',
  'orgazm',
  'hentai',
  'milf',
  'fetish',
  'fetiş',
  'bdsm',
  'escort',
  'stripper',
  'striptiz',
  'fifty shades',
  '365 days',
  '365 gün',
];

final _blocked = RegExp(
  '(^|[^\\p{L}\\p{N}])(${kBlockedWords.map(RegExp.escape).join('|')})',
  caseSensitive: false,
  unicode: true,
);

/// Whether a title should stay off the screen: flagged adult by TMDB, or one
/// of its names starts a word with a blocked word.
bool isBlockedTitle(Iterable<String?> names, {bool adult = false}) {
  if (adult) return true;
  for (final n in names) {
    if (n != null && n.isNotEmpty && _blocked.hasMatch(n.toLowerCase())) {
      return true;
    }
  }
  return false;
}
