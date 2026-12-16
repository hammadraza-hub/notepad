const { onCall, HttpsError } = require('firebase-functions/v2/https');
const { initializeApp } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { getFirestore } = require('firebase-admin/firestore');
const { getStorage } = require('firebase-admin/storage');
const { deleteOwnedAccount } = require('./account_cleanup');

initializeApp();

exports.deleteAccount = onCall({ timeoutSeconds: 540, memory: '512MiB' }, async (request) => {
  if (!request.auth) throw new HttpsError('unauthenticated', 'Sign in to delete your account.');
  try {
    return await deleteOwnedAccount({
      uid: request.auth.uid,
      authTime: request.auth.token.auth_time,
      now: Math.floor(Date.now() / 1000),
      firestore: getFirestore(), storage: getStorage(), auth: getAuth(),
    });
  } catch (error) {
    if (error.code === 'requires-recent-login') {
      throw new HttpsError('failed-precondition', error.message);
    }
    throw new HttpsError('unavailable', 'Account cleanup is incomplete. Please retry deletion.');
  }
});
