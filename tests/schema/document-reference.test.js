'use strict';

// repository.release.lifecycle and project.vulnerability-reporting.advisories
// share #DocumentReference. Needs the `cue` CLI on PATH, like `make lintyml`.

const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const test = require('node:test');
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const yaml = require('js-yaml');

const root = path.resolve(__dirname, '..', '..');
const example = yaml.load(fs.readFileSync(path.join(root, 'examples', 'example-full.yml'), 'utf8'));
const cle = 'https://tc54.org/schemas/cle/cle-1.0.0.schema.json';

function vet(document) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'si-docref-'));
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

function withLifecycle(entry) {
  const document = structuredClone(example);
  document.repository.release.lifecycle = [entry];
  return document;
}

function withAdvisories(entry) {
  const document = structuredClone(example);
  document.project['vulnerability-reporting'].advisories = [entry];
  return document;
}

test('lifecycle: an entry without purl is accepted', () => {
  const result = vet(withLifecycle({ 'predicate-uri': cle, location: 'https://example.com/cle.json' }));
  assert.equal(result.error, undefined, 'cue must be on PATH');
  assert.equal(result.status, 0, result.stderr);
});

test('lifecycle: a namespaced purl with qualifiers is accepted', () => {
  const result = vet(withLifecycle({
    purl: 'pkg:maven/org.example/foo?type=jar',
    'predicate-uri': cle,
    location: 'https://example.com/cle.json'
  }));
  assert.equal(result.status, 0, result.stderr);
});

test('lifecycle: a purl with a version is rejected', () => {
  const result = vet(withLifecycle({
    purl: 'pkg:npm/foobar@1.2.3',
    'predicate-uri': cle,
    location: 'https://example.com/cle.json'
  }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /lifecycle\.0\.purl/);
});

test('lifecycle: a purl without the pkg scheme is rejected', () => {
  const result = vet(withLifecycle({
    purl: 'npm/foobar',
    'predicate-uri': cle,
    location: 'https://example.com/cle.json'
  }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /lifecycle\.0\.purl/);
});

test('lifecycle: a location that is not a URL is rejected', () => {
  const result = vet(withLifecycle({ 'predicate-uri': cle, location: 'cle.json' }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /lifecycle\.0\.location/);
});

test('advisories: omitting predicate-uri is rejected', () => {
  const result = vet(withAdvisories({ location: 'https://example.com/advisories/all.json' }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /advisories\.0\."?predicate-uri"?/);
});

test('advisories: an unknown field is rejected', () => {
  const result = vet(withAdvisories({
    'predicate-uri': 'https://example.com/format',
    location: 'https://example.com/advisories/all.json',
    format: 'osv'
  }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /field not allowed/);
});
