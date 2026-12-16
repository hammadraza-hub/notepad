// A marker blocks client writes throughout deletion and keeps retries idempotent.
async function deleteOwnedAccount({ uid, authTime, firestore, storage, auth, now }) {
  const marker = firestore.collection('accountDeletions').doc(uid);
  const snapshot = await marker.get();
  if (!snapshot.exists && (!Number.isFinite(authTime) || now - authTime > 300)) {
    const error = new Error('Sign in again before deleting your account.');
    error.code = 'requires-recent-login';
    throw error;
  }
  await marker.set({ status: 'deleting' }, { merge: true });
  // Ignore only a missing bucket. Other failures preserve the marker for retry.
  try {
    await storage.bucket().deleteFiles({ prefix: `users/${uid}/` });
  } catch (error) {
    if (Number(error.code) !== 404) throw error;
  }
  await firestore.recursiveDelete(firestore.collection('users').doc(uid));
  try {
    await auth.deleteUser(uid);
  } catch (error) {
    if (error.code !== 'auth/user-not-found') throw error;
  }
  await marker.set({ status: 'complete' }, { merge: true });
  return { deleted: true };
}
module.exports = { deleteOwnedAccount };
