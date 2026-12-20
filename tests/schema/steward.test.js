'use strict';

// project.steward keeps accepting the uri and comment of a Link, and adds
// optional fields for the steward's legal entity and its CRA authorities.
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

function vet(document) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'si-steward-'));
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

function withSteward(steward) {
  const document = structuredClone(example);
  document.project.steward = steward;
  return document;
}

test('project.steward: only uri and comment, as before, is accepted', () => {
  const result = vet(withSteward({
    uri: 'https://example.com',
    comment: 'Some description of the relationship between this project and its steward.'
  }));
  assert.equal(result.error, undefined, 'cue must be on PATH');
  assert.equal(result.status, 0, result.stderr);
});

test('project.steward: a declaration that is not a URL is rejected', () => {
  const result = vet(withSteward({ ...example.project.steward, declaration: 'not-a-url' }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /project\.steward\.declaration/);
});

test('project.steward.csirt: omitting its comment is rejected', () => {
  const result = vet(withSteward({
    ...example.project.steward,
    csirt: { uri: 'https://csirt.example.com' }
  }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /project\.steward\.csirt\.comment/);
});

test('project.steward: an unknown field is rejected', () => {
  const result = vet(withSteward({ ...example.project.steward, jurisdiction: 'AT' }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /field not allowed/);
});

test('project.steward: a cybersecurity-policy that is not a URL is rejected', () => {
  const result = vet(withSteward({ ...example.project.steward, 'cybersecurity-policy': 'not-a-url' }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /project\.steward\."?cybersecurity-policy"?/);
});

test('project.steward.market-surveillance-authority: omitting its comment is rejected', () => {
  const result = vet(withSteward({
    ...example.project.steward,
    'market-surveillance-authority': { uri: 'https://msa.example.com' }
  }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /project\.steward\."?market-surveillance-authority"?\.comment/);
});

test('project.steward: an identifier without a scheme is rejected', () => {
  const result = vet(withSteward({ ...example.project.steward, identifier: 'XXXXXXXXXXXXXXXXXXXX' }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /project\.steward\.identifier/);
});

test('project.steward: an empty identifier is rejected', () => {
  const result = vet(withSteward({ ...example.project.steward, identifier: '' }));
  assert.notEqual(result.status, 0);
  assert.match(result.stderr, /project\.steward\.identifier/);
});
