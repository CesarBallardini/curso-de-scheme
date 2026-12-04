// The tag that puts a runnable Scheme block on a page: the EjecutorScheme
// component of the site's theme. Code travels URI-encoded, so that no
// character of it can be taken for Vue template syntax or HTML.

export interface EditorProps {
  /** The code shown in the editor. */
  readonly codigo: string;
  /** Hidden tests run by Verificar (exercises only). */
  readonly pruebas?: string;
}

export function editorTag(props: EditorProps): string {
  const attributes = [`codigo="${encodeURIComponent(props.codigo)}"`];
  if (props.pruebas !== undefined) attributes.push(`pruebas="${encodeURIComponent(props.pruebas)}"`);
  return `<EjecutorScheme ${attributes.join(" ")} />\n`;
}
