/**
 * ChurchVitals — Firestore Seed Script
 * Uses Application Default Credentials (firebase login already done).
 *
 * Run: node seed.js
 *
 * Schema:
 *   /churches/{id}           — Church profiles
 *   /districts/{id}          — District / Conference hierarchy
 *   /reports/{id}            — Period reports (all 7 modules per doc)
 *   /schemas/{id}            — CMS dynamic forms schema
 */

const admin = require('firebase-admin');

admin.initializeApp({
  credential: admin.credential.applicationDefault(),
  projectId: 'church-vitals-e2af1',
});

const db = admin.firestore();

// ─── Helpers ─────────────────────────────────────────────────────────────────

const ts = (y, m, d) => admin.firestore.Timestamp.fromDate(new Date(y, m - 1, d));
const now = admin.firestore.Timestamp.now();

function reportId(churchId, year, quarter) {
  return `${churchId}_${year}_Q${quarter}`;
}

// ─── 1. Users ───────────────────────────────────────────────────────────────────

const users = [
  {
    id: '7rdjcyhI58WbmaNCSWlEtpNPdvq2',
    uid: '7rdjcyhI58WbmaNCSWlEtpNPdvq2',
    email: 'admin@churchvitals.com',
    role: 'admin',
    isActive: true,
  },
  {
    id: 'pastor_seed_uid',
    uid: 'pastor_seed_uid',
    email: 'pastor@churchvitals.com',
    role: 'pastor',
    assignedChurchId: 'marikina-central',
    isActive: true,
  }
];

// ─── 2. Districts ─────────────────────────────────────────────────────────────

const districts = [
  {
    id: 'rizal-north',
    name: 'Rizal North District',
    conference: 'Central Luzon Conference',
    union: 'North Philippines Union Conference',
    division: 'Southern Asia-Pacific Division',
    pastor: 'Pastor Renato M. Villanueva',
  },
  {
    id: 'marikina-valley',
    name: 'Marikina Valley District',
    conference: 'Central Luzon Conference',
    union: 'North Philippines Union Conference',
    division: 'Southern Asia-Pacific Division',
    pastor: 'Pastor Emmanuel D. Cruz',
  },
];

// ─── 2. Churches ─────────────────────────────────────────────────────────────

const churches = [
  {
    id: 'marikina-central',
    name: 'Marikina Central SDA Church',
    districtId: 'marikina-valley',
    address: '123 Lilac St., Barangay Concepcion Uno, Marikina City',
    pastor: 'Pastor Emmanuel D. Cruz',
    churchClerk: 'Sis. Maria Lourdes Reyes',
    establishedYear: 1978,
    memberCountApprox: 320,
    status: 'organized', // organized | company | group
    coordinates: { lat: 14.6507, lng: 121.1029 },
  },
  {
    id: 'san-mateo-central',
    name: 'San Mateo Central SDA Church',
    districtId: 'rizal-north',
    address: '45 Sampaguita Ave., Barangay Guitnangbayan I, San Mateo, Rizal',
    pastor: 'Pastor Renato M. Villanueva',
    churchClerk: 'Bro. Joel P. Santos',
    establishedYear: 1985,
    memberCountApprox: 215,
    status: 'organized',
    coordinates: { lat: 14.6993, lng: 121.1218 },
  },
  {
    id: 'antipolo-hills',
    name: 'Antipolo Hills SDA Church',
    districtId: 'rizal-north',
    address: '88 Circumferential Rd., Barangay Dela Paz, Antipolo City',
    pastor: 'Pastor Renato M. Villanueva',
    churchClerk: 'Sis. Rowena G. Buenaventura',
    establishedYear: 1999,
    memberCountApprox: 145,
    status: 'organized',
  },
];

// ─── 3. Schemas ─────────────────────────────────────────────────────────────

const schemas = [
  {
    id: 'infrastructure',
    moduleKey: 'infrastructure',
    title: 'Church Data & Leaders',
    version: 1,
    fields: [
      {
        key: 'building_group',
        label: 'Building',
        type: 'group',
        subFields: [
          { key: 'building_type', label: 'Building Status', type: 'dropdown', options: ['With Own Church Building', 'Renting a Building', 'Others'] },
          { key: 'building_others', label: 'Others (Please specify)', type: 'text', isRequired: false },
          { key: 'construction_ongoing', label: 'Construction On-going (Date Started)', type: 'text', isRequired: false },
          { key: 'construction_completed', label: 'Construction Completed (Date Finished)', type: 'text', isRequired: false },
          { key: 'renovation_ongoing', label: 'Renovation On-going (Date Started)', type: 'text', isRequired: false },
          { key: 'renovation_completed', label: 'Renovation Completed (Date Finished)', type: 'text', isRequired: false },
          { key: 'dedication_date', label: 'Church Dedication (Date this year)', type: 'text', isRequired: false },
          { key: 'ground_breaking_date', label: 'Ground Breaking (Date this year)', type: 'text', isRequired: false },
        ],
      },
      {
        key: 'lot_group',
        label: 'Lot',
        type: 'group',
        subFields: [
          { key: 'lot_type', label: 'Lot Status', type: 'dropdown', options: ['With Lot (Titled)', 'With Lot (Non-Titled)', 'With Lot (With Rights)', 'No Lot', 'Others'] },
          { key: 'lot_others', label: 'Others (Please specify)', type: 'text', isRequired: false },
        ],
      },
      {
        key: 'leaders_group',
        label: 'Church Leaders',
        type: 'group',
        subFields: [
          { key: 'num_elders', label: 'Number of Elders', type: 'number' },
          { key: 'num_deacons', label: 'Number of Deacons', type: 'number' },
          { key: 'num_deaconesses', label: 'Number of Deaconesses', type: 'number' },
        ],
      },
    ],
  },
  {
    id: 'secretariat',
    moduleKey: 'secretariat',
    title: 'Secretariat, Family & Health',
    version: 1,
    fields: [
      {
        key: 'secretariat_stats',
        label: 'Secretariat Data',
        type: 'group',
        subFields: [
          { key: 'membership', label: 'Membership', type: 'number' },
          { key: 'reclaimed', label: 'Reclaimed', type: 'number' },
          { key: 'profession_of_faith', label: 'Profession of Faith', type: 'number' },
          { key: 'transfer_in', label: 'Transfer In', type: 'number' },
          { key: 'transfer_out', label: 'Transfer Out', type: 'number' },
          { key: 'death', label: 'Death', type: 'number' },
          { key: 'missing', label: 'Missing', type: 'number' },
          { key: 'dropped', label: 'Dropped', type: 'number' },
        ],
      },
      {
        key: 'family_ministries',
        label: 'Family Ministries',
        type: 'group',
        subFields: [
          { key: 'num_families', label: 'Number of Families', type: 'number' },
          { key: 'num_single_parent', label: 'Number of Single Parent', type: 'number' },
          { key: 'num_widow', label: 'Number of Widow', type: 'number' },
          { key: 'num_widower', label: 'Number of Widower', type: 'number' },
        ],
      },
      {
        key: 'health_apm',
        label: 'Health / APM',
        type: 'group',
        subFields: [
          { key: 'physically_challenged', label: 'Number of Physically Challenged', type: 'number' },
          { key: 'mentally_challenged', label: 'Number of Mentally & Emotionally Challenged', type: 'number' },
          { key: 'orphans', label: 'Number of Orphans & Vulnerable Children', type: 'number' },
          { key: 'hard_of_hearing', label: 'Number of Hard of hearing members', type: 'number' },
          { key: 'deaf_mute', label: 'Number of Deaf/Mute', type: 'number' },
          { key: 'blind', label: 'Number of Blind', type: 'number' },
          { key: 'caregivers', label: 'Number of Caregivers', type: 'number' },
          { key: 'newly_baptized_apm', label: 'Number of Newly Baptized APM members', type: 'number' },
          { key: 'senior_citizens', label: 'Number of Senior Citizens', type: 'number' },
        ],
      },
    ],
  },
  {
    id: 'sabbath_school',
    moduleKey: 'sabbath_school',
    title: 'Sabbath School & Nurture',
    version: 1,
    fields: [
      { key: 'care_groups', label: 'Number of Care Groups in your church', type: 'number' },
      {
        key: 'divine_service_attendance',
        label: 'Divine Service Attendance',
        type: 'group',
        subFields: [
          { key: 'divine_2nd_sabbath', label: '2nd Sabbath of the Quarter', type: 'number' },
          { key: 'divine_7th_sabbath', label: '7th Sabbath of the Quarter', type: 'number' },
        ],
      },
      {
        key: 'ss_attendance',
        label: 'Sabbath School Attendance',
        type: 'group',
        subFields: [
          { key: 'ss_2nd_sabbath', label: '2nd Sabbath of the Quarter', type: 'number' },
          { key: 'ss_7th_sabbath', label: '7th Sabbath of the Quarter', type: 'number' },
        ],
      },
      { key: 'attending_youth', label: 'Attending Youth (15-18 years old)', type: 'number' },
      { key: 'attending_adult', label: 'Attending Adult (19 and above)', type: 'number' },
      { key: 'extension_division', label: 'Extension Division', type: 'number' },
      { key: 'total_ss_membership', label: 'Total Sabbath School Membership', type: 'number' },
      { key: 'ss_classes_groups', label: 'No. of SS Classes/Small Groups', type: 'number' },
      { key: 'certified_superintendents', label: 'Certified SS Superintendents', type: 'number' },
      { key: 'certified_teachers', label: 'Certified SS Teachers', type: 'number' },
      { key: 'basic_level', label: 'Basic Level', type: 'number' },
      { key: 'intermediate_level', label: 'Intermediate Level', type: 'number' },
      { key: 'advanced_level', label: 'Advanced Level', type: 'number' },
      { key: 'studying_lesson', label: 'No. of Studying Lesson Quarterly', type: 'number' },
      { key: 'prayer_habit', label: 'Having 777 prayer habit', type: 'number' },
      { key: 'nurturing_classes', label: 'No. of Nurturing Classes', type: 'number' },
      { key: 'new_members_class', label: 'No. of New Members Class', type: 'number' },
      { key: 'nurturing_program', label: 'No. of Nurturing Program', type: 'number' },
      {
        key: 'nurture_metrics',
        label: 'Phase Key Indicators',
        type: 'group',
        subFields: [
          { key: 'mentor_assigned', label: 'Mentor: No. of new members assigned a mentor', type: 'number' },
          { key: 'mentor_meetings', label: 'Mentor: Frequency of mentor-mentee meetings per week', type: 'number' },
          { key: 'equip_classes', label: 'Equip: No. of new members attending nurturing classes regularly', type: 'number' },
          { key: 'equip_training', label: 'Equip: Number of training sessions conducted', type: 'number' },
          { key: 'send_out_outreach', label: 'Send Out: No. of new members engaged in outreach', type: 'number' },
          { key: 'send_out_community', label: 'Send Out: Number of community service/mission projects', type: 'number' },
        ],
      },
    ],
  },
  {
    id: 'ministries',
    moduleKey: 'ministries',
    title: 'Ministries & Stewardship',
    version: 1,
    fields: [
      {
        key: 'stewardship',
        label: 'Stewardship',
        type: 'group',
        subFields: [
          { key: 'tithe_givers', label: 'Number of Tithe Givers only', type: 'number' },
          { key: 'offering_givers', label: 'Number of Offering Givers only', type: 'number' },
          { key: 'tithe_offering_givers', label: 'Number of Tithe and Offering Givers', type: 'number' },
          { key: 'stw_promotions', label: 'Number of STW Promotions Conducted', type: 'number' },
        ],
      },
      {
        key: 'youth_ministries',
        label: 'Youth Ministries',
        type: 'group',
        subFields: [
          { key: 'voy_conducted', label: 'Number of Voice of Youth (VOY) conducted', type: 'number' },
          { key: 'youth_in_voy', label: 'Number of Youth involved in the Voice of Youth', type: 'number' },
          { key: 'baptism_voy', label: 'Number of Baptism from VOY', type: 'number' },
          { key: 'baptism_other_youth', label: 'Number of Baptism from other youth programs', type: 'number' },
          { key: 'pcm_amicus', label: 'Number of Students involved in PCM & AMiCUS', type: 'number' },
          { key: 'pathfinders', label: 'Number of Pathfinders (10-15 Years Old)', type: 'number' },
          { key: 'adventurers', label: 'Number of Adventurers (4-9 Years Old)', type: 'number' },
          { key: 'masterguides', label: 'Number of Masterguides (16 Years old and above)', type: 'number' },
          { key: 'yp', label: 'Number of YP (22-35 Years Old)', type: 'number' },
          { key: 'syl', label: 'Number of SYL (22-32 Years Old)', type: 'number' },
          { key: 'ambassadors', label: 'Number of Ambassadors (16-21 Years Old)', type: 'number' },
          { key: 'young_adult', label: 'Number of Young Adult (22-35 Years Old)', type: 'number' },
        ],
      },
      {
        key: 'womens_ministries',
        label: "Women's Ministries",
        type: 'group',
        subFields: [
          { key: 'evangelistic_meetings', label: 'Number of Evangelistic Meetings', type: 'number' },
          { key: 'other_meetings', label: 'Number of other Meetings', type: 'number' },
          { key: 'scholarship_division', label: 'Number of Scholarship Awarded by Division', type: 'number' },
          { key: 'scholarship_gc', label: 'Number of Scholarship Awarded by GC', type: 'number' },
          { key: 'retreats_congresses', label: 'Number of Retreats/Congresses', type: 'number' },
          { key: 'sda_women', label: 'Number of SDA Women attending WM Program', type: 'number' },
          { key: 'non_sda_women', label: 'Number of Non-SDA Women attending WM Program', type: 'number' },
          { key: 'reclaimed_women', label: 'Number of Reclaimed women', type: 'number' },
          { key: 'baptism_direct', label: 'Number of baptism from Direct Evangelism done by Women', type: 'number' },
          { key: 'baptism_participation', label: 'Number of baptism from participation/involvement in evangelism', type: 'number' },
          { key: 'training_seminars', label: 'Number of Training Seminars', type: 'number' },
          { key: 'abused_women', label: 'Number of Abused Women', type: 'number' },
          { key: 'health_issues', label: 'Number of Women with health issues', type: 'number' },
          { key: 'poverty', label: 'Number of women experiencing poverty', type: 'number' },
          { key: 'illiterate', label: 'Number of illiterate women', type: 'number' },
          { key: 'workloads', label: 'Number of workloads', type: 'number' },
          { key: 'lack_training', label: 'Number of women lack of training, mentoring, leadership opportunity', type: 'number' },
        ],
      },
      {
        key: 'personal_ministries',
        label: 'Personal Ministries',
        type: 'group',
        subFields: [
          { key: 'members_trained', label: 'No. of members trained this quarter', type: 'number' },
          { key: 'lay_evangelism', label: 'Lay Evangelism Conducted', type: 'number' },
          { key: 'trainings_seminars', label: 'Trainings - Seminars conducted', type: 'number' },
          { key: 'lay_bible_studies', label: 'No. of Lay Bible Studies', type: 'number' },
          { key: 'small_group_members', label: 'No. of Small Group Members', type: 'number' },
          { key: 'if_sda', label: 'No. of IF (Intercessory Family) SDA family', type: 'number' },
          { key: 'if_nonsda', label: 'No. of CF (Cared Family) non-sda family', type: 'number' },
          { key: 'ss_class', label: 'No. of Sabbath School Class', type: 'number' },
          { key: 'ss_class_members', label: 'No. of Sabbath School Class Members', type: 'number' },
          { key: 'revival_meetings', label: 'No. of Revival Meetings, Week of Prayer & Ten Days of Prayer', type: 'number' },
        ],
      },
    ],
  },
  {
    id: 'outreach_services',
    moduleKey: 'outreach_services',
    title: 'Outreach & Community',
    version: 1,
    fields: [
      {
        key: 'acs',
        label: 'Adventist Community Services',
        type: 'group',
        subFields: [
          { key: 'community_service_unit', label: 'Community Service Unit', type: 'number' },
          { key: 'adopt_barangay', label: 'No. of Adopt A Barangay Program', type: 'number' },
          { key: 'acs_trainings', label: 'No. of ACS Trainings', type: 'number' },
          { key: 'disaster_response_org', label: 'No. of Disaster Response Management Organization', type: 'number' },
          { key: 'acs_chapter', label: 'No. of ACS Chapter', type: 'number' },
          { key: 'trained_members_disaster', label: 'No. of Trained Members for Disaster Ready Church', type: 'number' },
        ],
      },
      {
        key: 'asi',
        label: 'ASI',
        type: 'group',
        subFields: [
          { key: 'businessmen_professionals', label: 'No. of Businessmen & Professionals', type: 'number' },
          { key: 'asi_chapters', label: 'No. of ASI Chapters', type: 'number' },
        ],
      },
      {
        key: 'ndr_iel',
        label: 'NDR-IEL',
        type: 'group',
        subFields: [
          { key: 'prayer_walk', label: 'Total number of members involved in Prayer Walk Program', type: 'number' },
          { key: 'evangelism_processes', label: 'Total members involved in different processes of evangelism', type: 'number' },
          { key: 'prep_health_event', label: 'Prepare: No. of Health-related event Conducted', type: 'number' },
          { key: 'prep_friendship', label: 'Prepare: No. of Friendship built', type: 'number' },
          { key: 'plant_literature', label: 'Plant: No. of Literature/VOP distributed/enrolled', type: 'number' },
          { key: 'plant_invitations', label: 'Plant: No. of Invitations/flyers/social media ad campaigns for Bible study given', type: 'number' },
          { key: 'cultivate_life_coach', label: 'Cultivate: No. of members attending Life Coach Reclaimer Ministry Training', type: 'number' },
          { key: 'cultivate_interests', label: 'Cultivate: No. of Interests regularly attending Bible study meetings', type: 'number' },
          { key: 'harvest_evangelistic', label: 'Harvest: No. of Evangelistic reaping conducted', type: 'number' },
          { key: 'harvest_pulpit_hope', label: 'Harvest: Number of members involved in "Pulpit of Hope"', type: 'number' },
          { key: 'preserve_mentors', label: 'Preserve: No. of New members with mentors', type: 'number' },
          { key: 'preserve_trained', label: 'Preserve: No. of New members trained in personal evangelism', type: 'number' },
          { key: 'preserve_retained', label: 'Preserve: No. of New members retained', type: 'number' },
        ],
      },
    ],
  },
  {
    id: 'childrens_ministry',
    moduleKey: 'childrens_ministry',
    title: "Children's Ministry",
    version: 1,
    fields: [
      {
        key: 'childrens_department',
        label: "Children's Ministry Department",
        type: 'group',
        subFields: [
          { key: 'baby_steps', label: 'No. of Baby Steps (Birth-12 months)', type: 'number' },
          { key: 'babies_parents', label: "No. of Babies' Parents", type: 'number' },
          { key: 'babies_teachers', label: "No. of Babies' Teachers", type: 'number' },
          { key: 'beginners', label: 'No. of Beginners (1-3 years)', type: 'number' },
          { key: 'beginners_parents', label: "No. of Beginners' Parents", type: 'number' },
          { key: 'beginners_teachers', label: "No. of Beginners' Teachers", type: 'number' },
          { key: 'kindergarten', label: 'No. of Kindergarten (4-6 years of old)', type: 'number' },
          { key: 'kindergarten_parents', label: 'No. of Kindergarten Parents', type: 'number' },
          { key: 'kindergarten_teachers', label: 'No. of Kindergarten Teachers', type: 'number' },
          { key: 'primary', label: 'No. of Primary (7-9 years old)', type: 'number' },
          { key: 'primary_parents', label: 'No. of Primary Parents', type: 'number' },
          { key: 'primary_teachers', label: 'No. of Primary Teachers', type: 'number' },
          { key: 'juniors', label: 'No. of Juniors (10-12 years old)', type: 'number' },
          { key: 'junior_parents', label: 'No. of Junior Parents', type: 'number' },
          { key: 'junior_teachers', label: 'No. of Junior Teachers', type: 'number' },
          { key: 'earliteens', label: 'No. of Earliteens (13-14 years old)', type: 'number' },
          { key: 'earliteen_parents', label: 'No. of Earliteen Parents', type: 'number' },
          { key: 'earliteen_teachers', label: 'No. of Earliteen Teachers', type: 'number' },
          { key: 'coordinator', label: "Number of Children's Ministries Coordinator", type: 'number' },
          { key: 'children_under_15', label: 'Number of children in the congregation under age 15', type: 'number' },
          { key: 'vbs_conducted', label: 'Number of Vacation Bible Schools conducted', type: 'number' },
          { key: 'vbs_sda_families', label: 'Number of children attending VBS: Seventh-day Adventist families', type: 'number' },
          { key: 'vbs_nonsda_families', label: 'Number of children attending VBS: Non-Seventh-day Adventist families', type: 'number' },
          { key: 'evangelistic_outreach_children', label: 'Number of evangelistic outreach program for children', type: 'number' },
          { key: 'baptismal_classes_conducted', label: 'Number of churches that conducted baptismal classes for children under age 15', type: 'number' },
          { key: 'children_baptized', label: 'Number of children under age 15 who were baptized this year', type: 'number' },
          { key: 'community_outreach_children', label: 'Number of community outreach and service opportunities in which children participated', type: 'number' },
          { key: 'kids_in_discipleship', label: 'Number of members attending the Kids in Discipleship', type: 'number' },
          { key: 'leader_teacher_training', label: 'Number of leader/teacher training seminars conducted', type: 'number' },
          { key: 'branch_ss', label: 'Number of Branch Sabbath School Conducted', type: 'number' },
          { key: 'other_community_outreach', label: 'Number of other community outreach conducted', type: 'number' },
        ],
      },
    ],
  },
  {
    id: 'education_publishing',
    moduleKey: 'education_publishing',
    title: 'Education & Publishing',
    version: 1,
    fields: [
      {
        key: 'education',
        label: 'Education Department (For Pastors assigned in Schools only)',
        type: 'group',
        subFields: [
          { key: 'total_students', label: 'Total number of students', type: 'number' },
          { key: 'sda_students', label: 'Number of SDA students', type: 'number' },
          { key: 'nonsda_students', label: 'Number of Non-SDA students', type: 'number' },
          { key: 'proby_regular_teachers', label: 'Number of Proby & regular teachers', type: 'number' },
          { key: 'contractual_teachers', label: 'Number of Contractual teachers', type: 'number' },
          { key: 'non_teaching_personnel', label: 'Number of non-teaching personnel', type: 'number' },
          { key: 'week_of_prayers', label: 'No. of Week of Prayers conducted this year', type: 'number' },
          { key: 'home_school_asso_meetings', label: 'No. of Home and School Asso. Meetings held this school year', type: 'number' },
          { key: 'school_board_meetings', label: 'No. of School Board meetings held this school year', type: 'number' },
          { key: 'pupil_physical_exam_date', label: 'Date pupil’s Physical Examination was conducted', type: 'text' },
          { key: 'school_foundation_day', label: 'Date School Foundation Day was held this school year', type: 'text' },
          { key: 'field_trip', label: 'Date and place of field trip/education tour held this school year', type: 'text' },
          { key: 'school_camping', label: 'Date and place of school camping held this school year', type: 'text' },
          { key: 'faculty_meetings', label: 'No. of faculty meetings held this school year', type: 'number' },
          { key: 'sop_week', label: 'Date SOP Week was held this school year', type: 'text' },
          { key: 'education_fellowship_date', label: 'Date Education Fellowship was held', type: 'text' },
          { key: 'baptismal_class_date', label: 'Date Baptismal Class was conducted', type: 'text' },
          { key: 'vop_class_date', label: 'Date VOP Class was conducted', type: 'text' },
          { key: 'functional_care_groups', label: 'No. Of Functional Care Groups', type: 'number' },
          { key: 'date_of_evangelism', label: 'Date of Evangelism', type: 'text' },
          { key: 'total_baptisms_school', label: 'Total Number of Baptism', type: 'number' },
        ],
      },
      {
        key: 'publishing',
        label: 'Publishing Department',
        type: 'group',
        subFields: [
          { key: 'num_les', label: 'Number of LEs in your Church', type: 'number' },
        ],
      },
    ],
  },
  {
    id: 'adventist_mission',
    moduleKey: 'adventist_mission',
    title: 'Adventist Mission',
    version: 1,
    fields: [
      {
        key: 'adventist_mission',
        label: 'Adventist Mission Tracking',
        type: 'group',
        subFields: [
          { key: 'new_entered_territory_count', label: 'Number of New Entered Territory - Barangay', type: 'number' },
          { key: 'new_entered_territory_names', label: 'List names of the Barangays for New Entered Territory', type: 'text' },
          { key: 'new_reached_territory_count', label: 'Number of New Reached Territory (Barangay)', type: 'number' },
          { key: 'new_reached_territory_names', label: 'List names of the Barangays for New Reached Territory', type: 'text' },
          { key: 'reached_territory_count', label: 'Number of Reached Territory - Barangay', type: 'number' },
          { key: 'reached_territory_names', label: 'List names of the Barangays for Reached Territory', type: 'text' },
        ],
      },
    ],
  },
];


// ─── 4. Write to Firestore ────────────────────────────────────────────────────

async function seed() {
  console.log('🌱 ChurchVitals — Seeding Firestore...\n');

  const batch1 = db.batch();

  // Users
  for (const u of users) {
    const ref = db.collection('users').doc(u.id);
    const { id, ...data } = u;
    batch1.set(ref, { ...data, createdAt: now });
    console.log(`  ✓ user:     ${u.email} (${u.role})`);
  }

  // Districts
  for (const d of districts) {
    const ref = db.collection('districts').doc(d.id);
    const { id, ...data } = d;
    batch1.set(ref, { ...data, createdAt: now });
    console.log(`  ✓ district: ${d.name}`);
  }

  // Churches
  for (const c of churches) {
    const ref = db.collection('churches').doc(c.id);
    const { id, ...data } = c;
    batch1.set(ref, { ...data, createdAt: now });
    console.log(`  ✓ church:   ${c.name}`);
  }

  // Schemas
  for (const s of schemas) {
    const ref = db.collection('schemas').doc(s.id);
    const { id, ...data } = s;
    batch1.set(ref, { ...data, createdAt: now });
    console.log(`  ✓ schema:   ${s.title}`);
  }

  // Bundle the schemas into the main template
  const templateDoc = {
    title: 'Standard ChurchVitals Report',
    version: 1,
    sections: schemas.map(s => {
      // Freezed object format
      const { id, ...rest } = s;
      return rest;
    }),
    createdAt: now,
  };
  const templateRef = db.collection('templates').doc('standard_report_v1');
  batch1.set(templateRef, templateDoc);
  console.log(`  ✓ template: Standard ChurchVitals Report`);

  await batch1.commit();
  console.log('\n  Districts, Churches, Schemas, & Template committed.\n');

  console.log('\n✅ Seed complete!');
  console.log(`   ${districts.length} districts`);
  console.log(`   ${churches.length} churches`);
  console.log(`   ${schemas.length} schemas`);
  console.log(`   1 master template\n`);

  process.exit(0);
}

seed().catch(err => {
  console.error('❌ Seed failed:', err);
  process.exit(1);
});
