const admin = require('firebase-admin');

admin.initializeApp({
  credential: admin.credential.applicationDefault(),
  projectId: 'church-vitals-e2af1',
});

const auth = admin.auth();
const db = admin.firestore();

const email = 'pastortest@churchvitals.com';
const password = 'password123';
const churchId = 'marikina-central';

async function createTestPastor() {
  let uid;
  try {
    const userRecord = await auth.getUserByEmail(email);
    uid = userRecord.uid;
    console.log(`Found existing test pastor in Auth. UID: ${uid}`);
    
    // Ensure password is correct
    await auth.updateUser(uid, { password: password });
    console.log(`Updated password to: ${password}`);
  } catch (error) {
    if (error.code === 'auth/user-not-found') {
      console.log(`Creating new test pastor in Auth...`);
      const newUser = await auth.createUser({
        email: email,
        emailVerified: true,
        password: password,
        displayName: 'Test Pastor (Marikina Central)',
      });
      uid = newUser.uid;
      console.log(`Created test pastor. UID: ${uid}`);
    } else {
      throw error;
    }
  }

  console.log(`Setting pastor role and assigning church in Firestore for UID: ${uid}`);
  await db.collection('users').doc(uid).set({
    email: email,
    role: 'pastor',
    assignedChurchId: churchId,
    isActive: true,
    updatedAt: admin.firestore.FieldValue.serverTimestamp(),
  }, { merge: true });

  await auth.setCustomUserClaims(uid, { role: 'pastor' });

  console.log('✅ Test Pastor account is ready!');
  console.log('--- LOGIN CREDENTIALS ---');
  console.log(`Email: ${email}`);
  console.log(`Password: ${password}`);
  console.log('-------------------------');
  
  process.exit(0);
}

createTestPastor().catch(console.error);
