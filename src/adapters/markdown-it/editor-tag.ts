// The tag that puts a runnable Scheme block on a page: the EjecutorScheme
// component of the site's theme, or EjecutorTerminos when the code contains
// λ (a block of lambda terms written as data: it adds a λ button and types λ
// for \). Code travels URI-encoded, so that no character of it can be taken
// for Vue template syntax or HTML.

export interface EditorProps {
  /** The code shown in the editor. */
  readonly codigo: string;
  /** Hidden tests run by Verificar (exercises only). */
  readonly pruebas?: string;
}

export function editorTag(props: EditorProps): string {
  const attributes = [`codigo="${encodeURIComponent(props.codigo)}"`];
  if (props.pruebas !== undefined) attributes.push(`pruebas="${encodeURIComponent(props.pruebas)}"`);
  const component = props.codigo.includes("λ") ? "EjecutorTerminos" : "EjecutorScheme";
  return `<${component} ${attributes.join(" ")} />\n`;
}
