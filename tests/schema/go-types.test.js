'use strict';

// The generated Go types must need no hand edits in consumers such as si-tooling.
// Needs the `cue` CLI on PATH, like `make lintyml`.

const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const test = require('node:test');
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');

const root = path.resolve(__dirname, '..', '..');

test('generated Go types keep project and repository optional, and name policy Policy', () => {
  // gengotypes writes into the working directory, so run it on a copy.
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'si-gotypes-'));
  try {
    for (const name of ['spec', 'gotypes']) {
      fs.cpSync(path.join(root, name), path.join(dir, name), { recursive: true });
    }
    const result = spawnSync(
      'cue', ['exp', 'gengotypes', 'spec/schema.cue', 'gotypes/go_types.cue'],
      { cwd: dir, encoding: 'utf8' });
    assert.equal(result.error, undefined, 'cue must be on PATH');
    assert.equal(result.status, 0, result.stderr);

    const generated = fs.readFileSync(path.join(dir, 'cue_types_gen.go'), 'utf8');
    assert.equal(generated.match(/^type SecurityInsights struct/gm)?.length, 1);
    assert.match(generated, /\tProject \*Project `json:"project,(omitempty|omitzero)"`/);
    assert.match(generated, /\tRepository \*Repository `json:"repository,(omitempty|omitzero)"`/);
    assert.match(generated, /\tPolicy \*URL `json:"policy,(omitempty|omitzero)"`/);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

// make lintcue only catches drift in fields that examples/example-full.yml sets; this compares the names directly.
test('the Go-only copy has the same top-level fields as #SecurityInsights', () => {
  const fields = (definition) => {
    const result = spawnSync(
      'cue', ['eval', '-O', 'spec/schema.cue', 'gotypes/go_types.cue', '-e', definition],
      { cwd: root, encoding: 'utf8' });
    assert.equal(result.status, 0, result.stderr);
    // Top-level fields are the unindented `name:`, `name?:` and `name!:` lines.
    return result.stdout.match(/^["\w-]+(?=[?!]?:)/gm).sort();
  };
  assert.deepEqual(fields('#SecurityInsightsType'), fields('#SecurityInsights'));
});
