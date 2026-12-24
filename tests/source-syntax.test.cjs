const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
test('classic inline game scripts parse', () => {
  const html = fs.readFileSync(path.join(__dirname, '..', 'index.html'), 'utf8');
  const scripts = [...html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script>/gi)].filter(m => !/\b(?:src|type)\s*=/.test(m[1]) && m[2].trim());
  assert.ok(scripts.length);
  for (const script of scripts) assert.doesNotThrow(() => new vm.Script(script[2]));
});
