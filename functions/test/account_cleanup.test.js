const test = require('node:test');
const assert = require('node:assert/strict');
const { deleteOwnedAccount } = require('../account_cleanup');

function dependencies({ existing = false, storageError, authError } = {}) {
  const calls = [];
  const marker = { get: async () => ({ exists: existing }),
    set: async (value) => calls.push(value.status) };
  return { calls, uid: 'alice', authTime: 950, now: 1000,
    firestore: { collection: (name) => ({ doc: (uid) =>
      name === 'accountDeletions' ? marker : `${name}/${uid}` }),
      recursiveDelete: async (path) => calls.push(path) },
    storage: { bucket: () => ({ deleteFiles: async ({ prefix }) => {
      calls.push(prefix); if (storageError) throw storageError;
    } }) },
    auth: { deleteUser: async (uid) => { calls.push(uid); if (authError) throw authError; } },
  };
}

test('deletes only the authenticated owner after blocking new writes', async () => {
  const args = dependencies();
  assert.deepEqual(await deleteOwnedAccount(args), { deleted: true });
  assert.deepEqual(args.calls, ['deleting', 'users/alice/', 'users/alice', 'alice', 'complete']);
});
test('rejects an old session before any deletion', async () => {
  const args = dependencies(); args.authTime = 1;
  await assert.rejects(deleteOwnedAccount(args), { code: 'requires-recent-login' });
  assert.deepEqual(args.calls, []);
});
test('retains identity and marker when storage cleanup fails', async () => {
  const args = dependencies({ storageError: new Error('offline') });
  await assert.rejects(deleteOwnedAccount(args), /offline/);
  assert.deepEqual(args.calls, ['deleting', 'users/alice/']);
});
test('retries an incomplete cleanup after the initial recent-login window', async () => {
  const args = dependencies({ existing: true, authError: { code: 'auth/user-not-found' } });
  args.authTime = 1;
  assert.deepEqual(await deleteOwnedAccount(args), { deleted: true });
  assert.equal(args.calls.at(-1), 'complete');
});
test('allows projects without a storage bucket', async () => {
  const args = dependencies({ storageError: { code: 404 } });
  assert.deepEqual(await deleteOwnedAccount(args), { deleted: true });
});
