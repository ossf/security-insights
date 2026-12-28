'use strict';

// purl is allowed on release attestations and release tool results only.
// Needs the `cue` CLI on PATH, like `make lintyml`.

const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const test = require('node:test');
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const yaml = require('js-yaml');

const root = path.resolve(__dirname, '..', '..');
const example = yaml.load(fs.readFileSync(path.join(root, 'examples', 'example-full.yml'), 'utf8'));

function vet(mutate) {
  const document = structuredClone(example);
  mutate(document);
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'si-relatt-'));
  try {
    const file = path.join(dir, 'candidate.yml');
    fs.writeFileSync(file, yaml.dump(document));
    return spawnSync('cue', ['vet', '-d', '#SecurityInsights', './spec', file], {
      cwd: root,
      encoding: 'utf8'
    });
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

const results = (d) => d.repository.security.tools[0].results;

test('purl is accepted on a release attestation and a release tool result', () => {
  const result = vet((d) => {
    d.repository.release.attestations[0].purl = 'pkg:npm/foobar';
    results(d).release.purl = 'pkg:npm/foobar';
  });
  assert.equal(result.error, undefined, 'cue must be on PATH');
  assert.equal(result.status, 0, result.stderr);
});

test('a purl with a version is rejected on a release attestation', () => {
  const result = vet((d) => { d.repository.release.attestations[0].purl = 'pkg:npm/foobar@1.2.3'; });
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /attestations\.0\.purl/);
});

test('a purl with a version is rejected on a release tool result', () => {
  const result = vet((d) => { results(d).release.purl = 'pkg:npm/foobar@1.2.3'; });
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /results\.release\.purl/);
});

for (const kind of ['adhoc', 'ci']) {
  test(`purl is rejected on ${kind} tool results`, () => {
    const result = vet((d) => { results(d)[kind].purl = 'pkg:npm/foobar'; });
    assert.notEqual(result.status, 0);
    assert.match(result.stderr, new RegExp(`results\\.${kind}\\.purl`));
  });
}
