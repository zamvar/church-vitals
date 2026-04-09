const admin = require('firebase-admin');

admin.initializeApp({
  credential: admin.credential.applicationDefault(),
  projectId: 'church-vitals-e2af1',
});

const auth = admin.auth();
const db = admin.firestore();

// The user's SSO email
const email = 'barrientoszamie@gmail.com'; 
const churchId = 'marikina-central'; // Test church

async function assignTestChurch() {
  let uid;
  try {
    const userRecord = await auth.getUserByEmail(email);
    uid = userRecord.uid;
    console.log(`Found existing SSO user. UID: ${uid}`);
  } catch (error) {
     console.error(`User ${email} not found!`);
     process.exit(1);
  }

  console.log(`Assigning missing test church to admin account in Firestore for UID: ${uid}`);
  await db.collection('users').doc(uid).set({
    assignedChurchId: churchId,
    // Note: We are keeping the role as 'admin', and simply adding the test church
  }, { merge: true });

  console.log(`✅ Super Admin ${email} is now assigned to test church ${churchId} for debugging!`);
  process.exit(0);
}

assignTestChurch().catch(console.error);
