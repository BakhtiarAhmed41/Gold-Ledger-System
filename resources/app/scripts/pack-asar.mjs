import { execSync } from "node:child_process";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { accessSync, constants } from "node:fs";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const appRoot = path.resolve(__dirname, "..");
const outDefault = path.join(appRoot, "..", "app.asar.new");
const outArg = process.argv[2];
const out = path.resolve(outArg || outDefault);

accessSync(path.join(appRoot, "dist", "index.html"), constants.R_OK);
accessSync(path.join(appRoot, "dist-electron", "main.js"), constants.R_OK);

execSync(`npx --yes @electron/asar pack "${appRoot}" "${out}"`, {
  stdio: "inherit",
  shell: true,
  env: process.env,
});
console.log("asar written:", out);
