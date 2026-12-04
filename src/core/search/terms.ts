// How the site's search box (VitePress's local search, MiniSearch) reads a
// word: in lower case and without accents, so that «funcion» finds
// «función»; at indexing time, Spanish words that carry no topic are left
// out. The two functions travel to the browser as their source text
// (VitePress serializes the search options), so each is self-contained: it
// uses nothing but its argument and what it declares inside. For the same
// reason Stryker does not mutate this file (stryker.config.json): its
// instrumented functions would call Stryker's own globals.

/** A word of a query: lower case, accents folded. */
export function queryTerm(term: string): string {
  return term
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

/** A word of a page: lower case, accents folded; a Spanish stop word is not indexed (null). */
export function indexTerm(term: string): string | null {
  const word = term
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
  const stopWords =
    " a al algo algunas algunos ante antes como con contra cual cuando de del desde donde durante e el " +
    "ella ellas ellos en entre era eran es esa esas ese eso esos esta estan estas este esto estos fue " +
    "ha han hasta hay la las le les lo los mas me mi mis mucho muy nada ni no nos o otra otras otro " +
    "otros para pero poco por porque que quien se sea sean ser si sin sobre son su sus tambien te " +
    "tiene tienen todo todos tu tus un una uno unos y ya ";
  return stopWords.includes(` ${word} `) ? null : word;
}
