// Split source into top-level forms so each one prints its own value (REPL style).
// Whatever cannot be closed is returned as one last chunk; the kernel reports it.
function formasTopLevel(src) {
  const formas = [];
  let i = 0;
  const n = src.length;
  const espacio = c => /\s/.test(c);
  while (i < n) {
    const c = src[i];
    if (espacio(c)) { i++; continue; }
    if (c === ';') { while (i < n && src[i] !== '\n') i++; continue; }
    if (c === '#' && src[i + 1] === '|') { const j = src.indexOf('|#', i + 2); i = j < 0 ? n : j + 2; continue; }
    const inicio = i;
    let prof = 0;
    let listo = false;
    while (i < n && !listo) {
      const d = src[i];
      if (d === '"') {
        i++;
        while (i < n && src[i] !== '"') i += src[i] === '\\' ? 2 : 1;
        i++;
      } else if (d === '#' && src[i + 1] === '\\') {
        i += 3;
        while (i < n && /[A-Za-z0-9-]/.test(src[i]) && /[A-Za-z]/.test(src[i - 1])) i++;
      } else if (d === ';') {
        while (i < n && src[i] !== '\n') i++;
      } else if (d === '(' || d === '[') { prof++; i++; }
      else if (d === ')' || d === ']') { prof--; i++; if (prof <= 0) listo = true; }
      else if (prof === 0 && "'`,@#".includes(d)) { i++; }
      else if (prof === 0) {
        while (i < n && !espacio(src[i]) && !'()[];"'.includes(src[i])) i++;
        listo = true;
      } else i++;
    }
    formas.push(src.slice(inicio, i));
    if (prof > 0) break;
  }
  return formas;
}

if (typeof module !== 'undefined') module.exports = { formasTopLevel };
