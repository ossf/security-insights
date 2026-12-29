'use strict';

const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');
const yaml = require('js-yaml');

const root = path.resolve(__dirname, '..', '..');
const version = fs.readFileSync(path.join(root, 'VERSION'), 'utf8').trim();
const major = /^v?(\d+)\./.exec(version);
assert.ok(major, `Cannot read the major version from VERSION: ${version}`);
const options = { skip: Number(major[1]) > 2 && 'A new major can retire v2 values' };

function loadExample(name) {
  return yaml.load(fs.readFileSync(path.join(root, 'examples', name), 'utf8'));
}

function assertValid(document) {
  const result = spawnSync('cue', ['vet', '-d', '#SecurityInsights', './spec', 'yaml:', '-'], {
    cwd: root,
    input: yaml.dump(document),
    encoding: 'utf8'
  });
  assert.ifError(result.error);
  assert.equal(result.status, 0, result.stderr);
}

// The v2.2.0 examples use only active and SCA. Pin both lists here so removing
// a value from the schema cannot also remove its test case.
const statuses = ['active', 'abandoned', 'concept', 'inactive', 'moved', 'suspended', 'unsupported', 'WIP'];
const toolTypes = ['fuzzing', 'container', 'secret', 'SCA', 'SAST', 'other'];

for (const status of statuses) {
  test(`v2.2.0 repository.status still accepted: ${status}`, options, () => {
    const document = loadExample('example-multi-repository-project-reuse.yml');
    document.repository.status = status;
    assertValid(document);
  });
}

for (const type of toolTypes) {
  test(`v2.2.0 repository.security.tools[].type still accepted: ${type}`, options, () => {
    const document = loadExample('example-full.yml');
    document.repository.security.tools[0].type = type;
    assertValid(document);
  });
}
