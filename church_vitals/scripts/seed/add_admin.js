const admin = require('firebase-admin');

admin.initializeApp({
  credential: admin.credential.applicationDefault(),
  projectId: 'church-vitals-e2af1',
});

const auth = admin.auth();
const db = admin.firestore();

const email = 'barrientoszamie@gmail.com';

async function setAdmin() {
  let uid;
  try {
    const userRecord = await auth.getUserByEmail(email);
    uid = userRecord.uid;
    console.log(`Found existing user in Firebase Auth. UID: ${uid}`);
  } catch (error) {
    if (error.code === 'auth/user-not-found') {
      console.log(`User not found in Auth. Creating user for ${email}...`);
      const newUser = await auth.createUser({
        email: email,
        emailVerified: true,
        displayName: 'Zamie Barrientos (Admin)',
      });
      uid = newUser.uid;
      console.log(`Created new user. UID: ${uid}`);
    } else {
      throw error;
    }
  }

  console.log(`Setting admin role in Firestore for UID: ${uid}`);
  await db.collection('users').doc(uid).set({
    email: email,
    role: 'admin',
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
  }, { merge: true });

  // Optionally set custom claims if you're using them instead of just Firestore rules
  await auth.setCustomUserClaims(uid, { role: 'admin' });

  console.log('✅ Admin account seeded successfully!');
  process.exit(0);
}

setAdmin().catch(console.error);
