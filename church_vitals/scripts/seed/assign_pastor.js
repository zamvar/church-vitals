const admin = require('firebase-admin');

admin.initializeApp({
  credential: admin.credential.applicationDefault(),
  projectId: 'church-vitals-e2af1',
});

const auth = admin.auth();
const db = admin.firestore();

// We'll use your default admin email
const email = 'barrientoszamie@gmail.com'; 
const churchId = 'marikina-central'; // One of the test churches seeded in the DB

async function assignPastor() {
  let uid;
  try {
    const userRecord = await auth.getUserByEmail(email);
    uid = userRecord.uid;
    console.log(`Found existing user. UID: ${uid}`);
  } catch (error) {
     console.error(`User ${email} not found!`);
     process.exit(1);
  }

  console.log(`Assigning church in Firestore for UID: ${uid}`);
  await db.collection('users').doc(uid).set({
    role: 'pastor',
    assignedChurchId: churchId,
  }, { merge: true });

  await auth.setCustomUserClaims(uid, { role: 'pastor' });

  console.log(`✅ Assigned ${email} to ${churchId} as a pastor!`);
  process.exit(0);
}

assignPastor().catch(console.error);
