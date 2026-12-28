import { test } from 'node:test';
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { existsSync, mkdirSync, mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { CLEAN_TARGETS, touchCommand } from '../../src/services/runner/rust.js';

test('rust runs re-stamp the written files, quoted, under /workspace', () => {
  assert.equal(touchCommand([]), '');
  assert.equal(
    touchCommand(['matrix_multiplication/src/lib.rs', "/odd'name/x.rs"]),
    "touch -c -- '/workspace/matrix_multiplication/src/lib.rs' '/workspace/odd'\\''name/x.rs'; ",
  );
});

test('the target cleanup deletes only cargo build output, never student code', () => {
  const ws = mkdtempSync(join(tmpdir(), 'ws-'));
  const put = (p: string) => {
    mkdirSync(join(ws, p, '..'), { recursive: true });
    writeFileSync(join(ws, p), 'x');
  };
  put('hello/src/main.rs');
  put('hello/Cargo.toml');
  put('hello/target/debug/hello');
  put('hello_test/target/debug/deps/a.rlib');
  put('hello_test/src/target/keep.rs'); // a module dir named target, deeper: kept
  const [cmd, , ...rest] = CLEAN_TARGETS;
  execFileSync(cmd!, [ws, ...rest]);
  assert.ok(existsSync(join(ws, 'hello/src/main.rs')));
  assert.ok(existsSync(join(ws, 'hello/Cargo.toml')));
  assert.ok(existsSync(join(ws, 'hello_test/src/target/keep.rs')));
  assert.ok(!existsSync(join(ws, 'hello/target')));
  assert.ok(!existsSync(join(ws, 'hello_test/target')));
  rmSync(ws, { recursive: true, force: true });
});
