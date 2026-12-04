// The Language of the course: Spanish, with the Snowball stemmer
// (@orama/stemmers) and the Snowball stop words.

import { stemmer } from "@orama/stemmers/spanish";
import { SPANISH_STOP_WORDS } from "../../core/assistant/stop-words.ts";
import type { Language } from "../../core/assistant/text.ts";

export const spanish: Language = { stem: stemmer, stopWords: SPANISH_STOP_WORDS };
