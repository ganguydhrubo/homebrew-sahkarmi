#!/usr/bin/env node
// Points the cask at the newest Sahkarmi release that has both Mac files (Apple Silicon and
// Intel). Prints "changed=true" when the cask file was rewritten. Needs no login.

import { appendFileSync, readFileSync, writeFileSync } from "node:fs";

const REPO = "ganguydhrubo/Sahkarmi";
const CASK = new URL("../Casks/sahkarmi.rb", import.meta.url);

const headers = { accept: "application/vnd.github+json", "user-agent": "sahkarmi-homebrew-tap" };
if (process.env.GITHUB_TOKEN) headers.authorization = `Bearer ${process.env.GITHUB_TOKEN}`;

const response = await fetch(`https://api.github.com/repos/${REPO}/releases?per_page=15`, {
  headers,
});
if (!response.ok) throw new Error(`GitHub API answered ${response.status}`);
const releases = (await response.json()).filter((release) => !release.draft && !release.prerelease);

function macFiles(release) {
  const version = release.tag_name.replace(/^v/, "");
  const find = (arch) =>
    release.assets.find((asset) => asset.name === `Sahkarmi-${version}-${arch}.dmg`);
  const arm = find("arm64");
  const intel = find("x64");
  return arm && intel ? { version, arm, intel, release } : null;
}

const newest = releases.map(macFiles).find(Boolean);
if (!newest) {
  console.log("No release with both Mac files yet.");
  process.exit(0);
}

/** SHA-256 from GitHub's own digest of the file, else from the release's checksum list. */
async function sha256(asset, release) {
  const digest = /^sha256:([0-9a-f]{64})$/i.exec(asset.digest ?? "")?.[1];
  if (digest) return digest.toLowerCase();
  const list = release.assets.find((candidate) => candidate.name === "SHA256SUMS-macos.txt");
  if (!list) throw new Error(`No checksum for ${asset.name}`);
  const text = await (await fetch(list.browser_download_url, { headers })).text();
  const line = text.split("\n").find((entry) => entry.trim().endsWith(asset.name));
  const sum = line?.trim().split(/\s+/)[0];
  if (!sum || !/^[0-9a-f]{64}$/i.test(sum)) throw new Error(`No checksum for ${asset.name}`);
  return sum.toLowerCase();
}

const arm = await sha256(newest.arm, newest.release);
const intel = await sha256(newest.intel, newest.release);

const before = readFileSync(CASK, "utf8");
const after = before
  .replace(/version "[^"]*"/, `version "${newest.version}"`)
  .replace(/sha256 arm:\s+"[0-9a-f]{64}"/, `sha256 arm:   "${arm}"`)
  .replace(/intel: "[0-9a-f]{64}"/, `intel: "${intel}"`);

const changed = after !== before;
if (changed) writeFileSync(CASK, after);
console.log(`Sahkarmi ${newest.version}  arm ${arm}  intel ${intel}`);
console.log(`changed=${changed}`);
if (process.env.GITHUB_OUTPUT) {
  appendFileSync(process.env.GITHUB_OUTPUT, `changed=${changed}\nversion=${newest.version}\n`);
}
