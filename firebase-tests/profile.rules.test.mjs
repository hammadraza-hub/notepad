import { readFileSync } from 'node:fs';
import { test, before, after, beforeEach } from 'node:test';
import { initializeTestEnvironment, assertFails, assertSucceeds } from '@firebase/rules-unit-testing';
import { doc, setDoc, getDoc, updateDoc, deleteDoc, serverTimestamp, Timestamp } from 'firebase/firestore';

let env;
before(async () => {
  env = await initializeTestEnvironment({ projectId: 'demo-notenest', firestore: {
    host: '127.0.0.1', port: 8080,
    rules: readFileSync(new URL('../firestore.rules', import.meta.url), 'utf8'),
  }});
});
beforeEach(async () => env.clearFirestore());
after(async () => env?.cleanup());
const profile = (uid = 'alice') => ({ uid, email: 'alice@example.com', displayName: 'Alice',
  photoUrl: null, isAnonymous: false, bio: '', createdAt: serverTimestamp(),
  updatedAt: serverTimestamp(), lastSignInAt: serverTimestamp(),
  preferences: { theme: 'system', notificationsEnabled: true } });
const ref = (actor, owner = 'alice') => doc(env.authenticatedContext(actor).firestore(), `users/${owner}`);

test('owner creates, reads and updates profile', async () => {
  await assertSucceeds(setDoc(ref('alice'), profile()));
  await assertSucceeds(getDoc(ref('alice')));
  await assertSucceeds(updateDoc(ref('alice'), { bio: 'My notes', updatedAt: serverTimestamp() }));
});
test('denies unauthenticated and cross-user reads and writes', async () => {
  await assertSucceeds(setDoc(ref('alice'), profile()));
  await assertFails(getDoc(ref('bob')));
  await assertFails(setDoc(ref('bob'), profile()));
  await assertFails(getDoc(doc(env.unauthenticatedContext().firestore(), 'users/alice')));
});
test('rejects ownership changes, server fields and excessive values', async () => {
  await assertSucceeds(setDoc(ref('alice'), profile()));
  for (const data of [{ uid: 'bob' }, { role: 'admin' }, { createdAt: Timestamp.fromMillis(1) },
      { displayName: 'x'.repeat(101) }, { bio: 'x'.repeat(1001) }, { isAnonymous: 'false' }]) {
    await assertFails(updateDoc(ref('alice'), { ...data, updatedAt: serverTimestamp() }));
  }
});
test('client cannot delete a profile or write a deletion marker', async () => {
  await assertSucceeds(setDoc(ref('alice'), profile()));
  await assertFails(deleteDoc(ref('alice')));
  await assertFails(setDoc(doc(env.authenticatedContext('alice').firestore(), 'accountDeletions/alice'), {}));
});
test('deletion marker blocks new writes and reads throughout cleanup', async () => {
  await assertSucceeds(setDoc(ref('alice'), profile()));
  await env.withSecurityRulesDisabled(async (context) => {
    await setDoc(doc(context.firestore(), 'accountDeletions/alice'), { status: 'deleting' });
  });
  await assertFails(getDoc(ref('alice')));
  await assertFails(updateDoc(ref('alice'), { bio: 'race', updatedAt: serverTimestamp() }));
});
