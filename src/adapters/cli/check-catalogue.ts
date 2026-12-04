// make catalogo: the catalogue of Part I is complete for every chapter that has one.
import { checkCatalogue } from "../../application/check-catalogue.ts";
import { FileSystemRepository } from "../fs/repository.ts";
import { main } from "./main.ts";

await main(() => {
  const files = new FileSystemRepository(process.cwd());
  return checkCatalogue({ plan: files, pages: files, files });
});
