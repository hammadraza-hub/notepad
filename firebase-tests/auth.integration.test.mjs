import { test } from 'node:test';
import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { initializeApp, deleteApp } from 'firebase/app';
import { getAuth, connectAuthEmulator, signInAnonymously, EmailAuthProvider,
  linkWithCredential, signOut, signInWithEmailAndPassword, updateProfile,
  sendEmailVerification, sendPasswordResetEmail, applyActionCode, confirmPasswordReset, reload } from 'firebase/auth';
import { getFirestore, connectFirestoreEmulator, setDoc, getDoc, doc, serverTimestamp } from 'firebase/firestore';
import { getFunctions, connectFunctionsEmulator, httpsCallable } from 'firebase/functions';

const require = createRequire(new URL('../functions/index.js', import.meta.url));
const { initializeApp: initializeAdmin, deleteApp: deleteAdmin } = require('firebase-admin/app');
const { getFirestore: adminFirestore } = require('firebase-admin/firestore');
const { getAuth: adminAuth } = require('firebase-admin/auth');
const { getStorage: adminStorage } = require('firebase-admin/storage');

test('guest links to email, returns after logout and deletes owned cloud data', { timeout: 120000 }, async () => {
  const app = initializeApp({ projectId: 'demo-notenest', apiKey: 'test-key' }, 'auth-integration');
  const auth = getAuth(app);
  connectAuthEmulator(auth, 'http://127.0.0.1:9099', { disableWarnings: true });
  const db = getFirestore(app);
  connectFirestoreEmulator(db, '127.0.0.1', 8080);
  const functions = getFunctions(app);
  connectFunctionsEmulator(functions, '127.0.0.1', 5001);
  const admin = initializeAdmin({ projectId: 'demo-notenest', storageBucket: 'demo-notenest.appspot.com' }, 'integration-admin');
  try {
    const guest = await signInAnonymously(auth);
    const uid = guest.user.uid;
    const email = `module1-${Date.now()}@example.test`;
    await linkWithCredential(guest.user, EmailAuthProvider.credential(email, 'test-password-123'));
    assert.equal(auth.currentUser.uid, uid);
    await updateProfile(auth.currentUser, { displayName: 'Module One' });
    await sendEmailVerification(auth.currentUser);
    await sendPasswordResetEmail(auth, email);
    const actions = await (await fetch('http://127.0.0.1:9099/emulator/v1/projects/demo-notenest/oobCodes')).json();
    const codes = actions.oobCodes.filter((action) => action.email === email);
    await applyActionCode(auth, codes.find((action) => action.requestType === 'VERIFY_EMAIL').oobCode);
    await reload(auth.currentUser);
    assert.equal(auth.currentUser.emailVerified, true);
    await confirmPasswordReset(auth, codes.find((action) => action.requestType === 'PASSWORD_RESET').oobCode, 'updated-password-123');
    await setDoc(doc(db, 'users', uid), {
      uid, email, displayName: 'Module One', photoUrl: null, isAnonymous: false, bio: 'Test profile',
      createdAt: serverTimestamp(), updatedAt: serverTimestamp(), lastSignInAt: serverTimestamp(),
      preferences: { theme: 'system', notificationsEnabled: true },
    });
    await signOut(auth);
    await signInWithEmailAndPassword(auth, email, 'updated-password-123');
    assert.equal(auth.currentUser.uid, uid);
    assert.equal((await getDoc(doc(db, 'users', uid))).data().bio, 'Test profile');
    await adminFirestore(admin).doc(`users/${uid}/notes/note/attachments/file`).set({ test: true });
    await adminStorage(admin).bucket().file(`users/${uid}/notes/note/test.txt`).save('test attachment');
    const result = await httpsCallable(functions, 'deleteAccount')({});
    assert.equal(result.data.deleted, true);
    assert.equal((await adminFirestore(admin).doc(`users/${uid}`).get()).exists, false);
    assert.equal((await adminFirestore(admin).doc(`users/${uid}/notes/note/attachments/file`).get()).exists, false);
    assert.equal((await adminStorage(admin).bucket().getFiles({ prefix: `users/${uid}/` }))[0].length, 0);
    await assert.rejects(adminAuth(admin).getUser(uid), { code: 'auth/user-not-found' });
  } finally {
    await deleteApp(app);
    await deleteAdmin(admin);
  }
});
