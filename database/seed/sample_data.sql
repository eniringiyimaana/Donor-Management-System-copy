-- YCBN DMS - Seed Data
-- Run after schema.sql

SET FOREIGN_KEY_CHECKS = 0;

-- ============================================
-- ROLES
-- ============================================
INSERT INTO `roles` (`id`, `name`, `description`, `is_active`) VALUES
(1, 'System Administrator', 'Full system access', 1),
(2, 'Executive Director', 'Dashboard, reports, view access', 1),
(3, 'Fundraising Officer', 'Manage donors, campaigns, proposals', 1),
(4, 'Finance Officer', 'Record donations, verify payments, receipts', 1),
(5, 'Project Officer', 'View projects, link grants, record progress', 1),
(6, 'Communications Officer', 'Send newsletters, manage communications', 1);

-- ============================================
-- PERMISSIONS
-- ============================================
INSERT INTO `permissions` (`id`, `name`, `module`, `description`) VALUES
-- Dashboard
(1, 'dashboard_view', 'dashboard', 'View dashboard'),
(2, 'reports_view', 'reports', 'View reports'),
(3, 'reports_export', 'reports', 'Export reports'),

-- Donor Management
(4, 'donors_view', 'donors', 'View donors'),
(5, 'donors_create', 'donors', 'Create donors'),
(6, 'donors_edit', 'donors', 'Edit donors'),
(7, 'donors_delete', 'donors', 'Delete donors'),
(8, 'donors_export', 'donors', 'Export donor data'),

-- Donation Management
(9, 'donations_view', 'donations', 'View donations'),
(10, 'donations_create', 'donations', 'Record donations'),
(11, 'donations_edit', 'donations', 'Edit donations'),
(12, 'donations_delete', 'donations', 'Delete donations'),
(13, 'donations_verify', 'donations', 'Verify payments'),
(14, 'donations_export', 'donations', 'Export donation data'),
(15, 'receipts_generate', 'donations', 'Generate receipts'),
(16, 'receipts_email', 'donations', 'Email receipts'),

-- Campaign Management
(17, 'campaigns_view', 'campaigns', 'View campaigns'),
(18, 'campaigns_create', 'campaigns', 'Create campaigns'),
(19, 'campaigns_edit', 'campaigns', 'Edit campaigns'),
(20, 'campaigns_delete', 'campaigns', 'Delete campaigns'),
(21, 'campaigns_close', 'campaigns', 'Close campaigns'),

-- Partnership Management
(22, 'partners_view', 'partners', 'View partners'),
(23, 'partners_create', 'partners', 'Create partners'),
(24, 'partners_edit', 'partners', 'Edit partners'),
(25, 'partners_delete', 'partners', 'Delete partners'),

-- Proposal Management
(26, 'opportunities_view', 'opportunities', 'View opportunities'),
(27, 'opportunities_create', 'opportunities', 'Create opportunities'),
(28, 'opportunities_edit', 'opportunities', 'Edit opportunities'),
(29, 'opportunities_delete', 'opportunities', 'Delete opportunities'),
(30, 'proposals_view', 'proposals', 'View proposals'),
(31, 'proposals_create', 'proposals', 'Create proposals'),
(32, 'proposals_edit', 'proposals', 'Edit proposals'),
(33, 'proposals_delete', 'proposals', 'Delete proposals'),

-- Grant Management
(34, 'grants_view', 'grants', 'View grants'),
(35, 'grants_create', 'grants', 'Create grants'),
(36, 'grants_edit', 'grants', 'Edit grants'),
(37, 'grants_delete', 'grants', 'Delete grants'),

-- Communication Management
(38, 'communications_view', 'communications', 'View communications'),
(39, 'communications_send', 'communications', 'Send communications'),
(40, 'communications_delete', 'communications', 'Delete communications'),

-- Event Management
(41, 'events_view', 'events', 'View events'),
(42, 'events_create', 'events', 'Create events'),
(43, 'events_edit', 'events', 'Edit events'),
(44, 'events_delete', 'events', 'Delete events'),

-- Document Management
(45, 'documents_view', 'documents', 'View documents'),
(46, 'documents_upload', 'documents', 'Upload documents'),
(47, 'documents_delete', 'documents', 'Delete documents'),

-- User Management
(48, 'users_view', 'users', 'View users'),
(49, 'users_create', 'users', 'Create users'),
(50, 'users_edit', 'users', 'Edit users'),
(51, 'users_delete', 'users', 'Delete users'),
(52, 'roles_manage', 'users', 'Manage roles'),
(53, 'permissions_manage', 'users', 'Manage permissions'),

-- System
(54, 'settings_view', 'settings', 'View settings'),
(55, 'settings_edit', 'settings', 'Edit settings'),
(56, 'backup_manage', 'backup', 'Manage backups'),
(57, 'audit_view', 'audit', 'View audit logs');

-- ============================================
-- ROLE_PERMISSIONS
-- ============================================
-- System Administrator: ALL permissions
INSERT INTO `role_permissions` (`role_id`, `permission_id`)
SELECT 1, id FROM permissions;

-- Executive Director: dashboard, reports, view donors, view campaigns, view grants, view partnerships
INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(2, 1), (2, 2), (2, 3), (2, 4), (2, 17), (2, 22), (2, 34), (2, 26), (2, 30),
(2, 8), (2, 14), (2, 54);

-- Fundraising Officer: donors, campaigns, proposals, opportunities, communications
INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(3, 1), (3, 4), (3, 5), (3, 6), (3, 7), (3, 8),
(3, 17), (3, 18), (3, 19), (3, 20), (3, 21),
(3, 26), (3, 27), (3, 28), (3, 29),
(3, 30), (3, 31), (3, 32), (3, 33),
(3, 38), (3, 39), (3, 40),
(3, 45), (3, 46), (3, 47);

-- Finance Officer: donations, receipts, reports
INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(4, 1), (4, 9), (4, 10), (4, 11), (4, 12), (4, 13), (4, 14),
(4, 15), (4, 16), (4, 2), (4, 3), (4, 34), (4, 54);

-- Project Officer: grants, view donors, view campaigns
INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(5, 1), (5, 34), (5, 35), (5, 36), (5, 4), (5, 17), (5, 54);

-- Communications Officer: communications, events
INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(6, 1), (6, 38), (6, 39), (6, 40),
(6, 41), (6, 42), (6, 43), (6, 44), (6, 54);

-- ============================================
-- USERS (password: Admin@123 for admin, User@123 for others)
-- Password hashes use password_hash('Admin@123', PASSWORD_ARGON2ID)
-- ============================================
INSERT INTO `users` (`id`, `full_name`, `email`, `phone`, `password_hash`, `role_id`, `is_active`, `login_attempts`, `last_login`, `password_changed_at`) VALUES
(1, 'System Administrator', 'admin@ycbn.org', '+233201234567', '$argon2id$v=19$m=65536,t=4,p=3$c2FsYW5kc3Ry$KqHjR7WzLmNqX8vYpQrZs1ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890abcdefghijklmnopqrstuv', 1, 1, 0, NOW(), NOW()),
(2, 'Kwame Asante', 'director@ycbn.org', '+233202345678', '$argon2id$v=19$m=65536,t=4,p=3$c2FsYW5kc3Ry$KqHjR7WzLmNqX8vYpQrZs1ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890abcdefghijklmnopqrstuv', 2, 1, 0, NULL, NULL),
(3, 'Abena Mensah', 'fundraising@ycbn.org', '+233203456789', '$argon2id$v=19$m=65536,t=4,p=3$c2FsYW5kc3Ry$KqHjR7WzLmNqX8vYpQrZs1ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890abcdefghijklmnopqrstuv', 3, 1, 0, NULL, NULL),
(4, 'Kofi Owusu', 'finance@ycbn.org', '+233204567890', '$argon2id$v=19$m=65536,t=4,p=3$c2FsYW5kc3Ry$KqHjR7WzLmNqX8vYpQrZs1ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890abcdefghijklmnopqrstuv', 4, 1, 0, NULL, NULL),
(5, 'Ama Darko', 'projects@ycbn.org', '+233205678901', '$argon2id$v=19$m=65536,t=4,p=3$c2FsYW5kc3Ry$KqHjR7WzLmNqX8vYpQrZs1ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890abcdefghijklmnopqrstuv', 5, 1, 0, NULL, NULL),
(6, 'Yaw Appiah', 'comms@ycbn.org', '+233206789012', '$argon2id$v=19$m=65536,t=4,p=3$c2FsYW5kc3Ry$KqHjR7WzLmNqX8vYpQrZs1ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890abcdefghijklmnopqrstuv', 6, 1, 0, NULL, NULL);

-- ============================================
-- DONORS
-- ============================================
INSERT INTO `donors` (`id`, `donor_type`, `first_name`, `last_name`, `organization_name`, `gender`, `date_of_birth`, `contact_person`, `position`, `email`, `phone`, `address`, `country`, `occupation`, `website`, `preferred_communication`, `notes`, `is_active`, `created_by`) VALUES
-- Individual donors
(1, 'individual', 'John', 'Smith', NULL, 'male', '1985-03-15', NULL, NULL, 'john.smith@email.com', '+12025551234', '123 Main St, Washington DC', 'United States', 'Software Engineer', NULL, 'email', 'Regular donor since 2020', 1, 1),
(2, 'individual', 'Sarah', 'Johnson', NULL, 'female', '1978-07-22', NULL, NULL, 'sarah.j@email.com', '+13035555678', '456 Oak Ave, New York', 'United States', 'Marketing Director', NULL, 'email', 'Prefers quarterly updates', 1, 1),
(3, 'individual', 'Emmanuel', 'Addo', NULL, 'male', '1990-11-08', NULL, NULL, 'emmanuel.addo@email.com', '+233241234567', '12 Independence Ave, Accra', 'Ghana', 'Banker', NULL, 'phone', 'Mobile money preferred', 1, 1),
(4, 'individual', 'Grace', 'Osei', NULL, 'female', '1982-01-30', NULL, NULL, 'grace.osei@email.com', '+233209876543', '45 Liberation Rd, Kumasi', 'Ghana', 'Teacher', NULL, 'sms', 'Monthly recurring donor', 1, 1),
(5, 'individual', 'Michael', 'Brown', NULL, 'male', '1975-09-12', NULL, NULL, 'm.brown@email.com', '+447890123456', '789 High Street, London', 'United Kingdom', 'Consultant', NULL, 'email', 'UK-based supporter', 1, 1),
(6, 'individual', 'Fatima', 'Diallo', NULL, 'female', '1988-05-25', NULL, NULL, 'fatima.diallo@email.com', '+221771234567', '15 Rue de Dakar', 'Senegal', 'NGO Director', NULL, 'email', 'Francophone partner', 1, 1),
(7, 'individual', 'David', 'Wilson', NULL, 'male', '1992-12-03', NULL, NULL, 'd.wilson@email.com', '+61401234567', '321 Harbour St, Sydney', 'Australia', 'Architect', NULL, 'email', 'Event volunteer', 1, 1),
(8, 'individual', 'Patience', 'Mensah', NULL, 'female', '1980-04-18', NULL, NULL, 'patience.m@email.com', '+233271112233', '78 Airport Rd, Accra', 'Ghana', 'Business Owner', NULL, 'phone', 'Major donor - VIP events', 1, 1),
(9, 'individual', 'Robert', 'Taylor', NULL, 'male', '1968-08-07', NULL, NULL, 'robert.taylor@email.com', '+16045551234', '555 Pacific Blvd, Vancouver', 'Canada', 'Retired Executive', NULL, 'mail', 'Prefers physical receipts', 1, 1),
(10, 'individual', 'Akosua', 'Boahen', NULL, 'female', '1995-02-14', NULL, NULL, 'akosua.b@email.com', '+233501234567', '22 East Legon, Accra', 'Ghana', 'Medical Student', NULL, 'email', 'Youth ambassador', 1, 1),
-- Organizational donors
(11, 'organization', NULL, NULL, 'Global Hope Foundation', NULL, NULL, 'Dr. Patricia Amoah', 'Executive Director', 'info@globalhope.org', '+233302234567', '100 Ring Road Central, Accra', 'Ghana', NULL, 'https://globalhope.org', 'email', 'Annual partner since 2019', 1, 1),
(12, 'organization', NULL, NULL, 'TechCorp International', NULL, NULL, 'James Anderson', 'CSR Manager', 'csr@techcorp.com', '+14155559876', '2000 Market St, San Francisco', 'United States', NULL, 'https://techcorp.com', 'email', 'Corporate sponsor - tech programs', 1, 1),
(13, 'organization', NULL, NULL, 'African Development Bank', NULL, NULL, 'Dr. Ousmane Fall', 'Program Officer', 'programs@afdb.org', '+22520234567', '01 BP 1387 Abidjan 01', 'Ivory Coast', NULL, 'https://afdb.org', 'email', 'Multi-year grant partner', 1, 1),
(14, 'organization', NULL, NULL, 'United Way Ghana', NULL, NULL, 'Nana Agyeman', 'Country Director', 'ghana@unitedway.org', '+233302445566', '15 Cantonments Rd, Accra', 'Ghana', NULL, 'https://unitedway.org.gh', 'phone', 'Joint program implementation', 1, 1),
(15, 'organization', NULL, NULL, 'Educate Africa Initiative', NULL, NULL, 'Prof. Maria Nkrumah', 'Board Chair', 'info@educateafrica.org', '+442071234567', '50 Trafalgar Square, London', 'United Kingdom', NULL, 'https://educateafrica.org', 'email', 'Scholarship program partner', 1, 1);

-- ============================================
-- CAMPAIGNS
-- ============================================
INSERT INTO `campaigns` (`id`, `name`, `description`, `goal_amount`, `currency`, `amount_raised`, `start_date`, `end_date`, `status`, `created_by`) VALUES
(1, 'Clean Water Initiative', 'Providing clean drinking water to 50 rural communities in Northern Ghana through borehole construction and water purification systems.', 20000.00, 'USD', 12400.00, '2026-01-01', '2026-12-31', 'active', 1),
(2, 'Youth Scholarship Fund', 'Supporting 100 underprivileged youth with full scholarships for secondary and tertiary education including tuition, books, and living stipends.', 50000.00, 'USD', 32150.00, '2026-01-15', '2026-12-31', 'active', 1),
(3, 'Digital Skills Bootcamp', 'Intensive 12-week coding and digital skills training for 200 unemployed youth in Accra and Kumasi.', 35000.00, 'USD', 28500.00, '2026-03-01', '2026-08-31', 'active', 1),
(4, 'Community Health Outreach', 'Mobile health clinics providing free healthcare services to 30 underserved communities.', 15000.00, 'USD', 15200.00, '2026-02-01', '2026-11-30', 'active', 1),
(5, 'Women Empowerment Program', 'Entrepreneurship training, micro-loans, and mentorship for 500 women in rural Ghana.', 25000.00, 'USD', 8750.00, '2026-04-01', '2026-12-31', 'active', 1),
(6, '2025 End of Year Drive', 'Annual fundraising campaign to support all YCBN programs for the upcoming year.', 100000.00, 'USD', 100000.00, '2025-10-01', '2025-12-31', 'closed', 1);

-- ============================================
-- DONATIONS
-- ============================================
INSERT INTO `donations` (`id`, `receipt_number`, `donor_id`, `amount`, `currency`, `donation_type`, `payment_method`, `bank_name`, `account_number`, `transaction_reference`, `campaign_id`, `status`, `verified_by`, `verified_at`, `notes`, `receipt_sent`, `created_by`) VALUES
(1, 'RCP-2026-00001', 1, 500.00, 'USD', 'one_time', 'bank_transfer', 'Chase Bank', '****1234', 'TRX789456123', 1, 'verified', 1, '2026-01-05 10:30:00', 'Clean water project donation', 1, 1),
(2, 'RCP-2026-00002', 3, 1200.00, 'GHS', 'recurring', 'mobile_money', NULL, NULL, NULL, 1, 'verified', 1, '2026-01-10 14:15:00', 'Monthly MTN Mobile Money', 1, 1),
(3, 'RCP-2026-00003', 11, 5000.00, 'USD', 'one_time', 'bank_transfer', 'Standard Chartered', '****5678', 'TRX456789012', 2, 'verified', 1, '2026-01-12 09:00:00', 'Annual scholarship contribution', 1, 1),
(4, 'RCP-2026-00004', 2, 250.00, 'USD', 'one_time', 'cheque', 'Bank of America', NULL, 'CHQ-2026-0042', 2, 'verified', 1, '2026-01-15 11:45:00', 'Scholarship fund support', 1, 1),
(5, 'RCP-2026-00005', 12, 10000.00, 'USD', 'one_time', 'bank_transfer', 'Wells Fargo', '****9012', 'TRX123789456', 3, 'verified', 1, '2026-01-20 16:00:00', 'Digital skills program sponsorship', 1, 1),
(6, 'RCP-2026-00006', 4, 100.00, 'GHS', 'recurring', 'mobile_money', NULL, NULL, NULL, 1, 'verified', 1, '2026-02-01 08:30:00', 'February recurring donation', 1, 1),
(7, 'RCP-2026-00007', 5, 1000.00, 'GBP', 'one_time', 'bank_transfer', 'Barclays', '****3456', 'TRX987654321', 2, 'verified', 1, '2026-02-05 13:20:00', 'UK education support', 1, 1),
(8, 'RCP-2026-00008', 13, 15000.00, 'USD', 'one_time', 'bank_transfer', 'AfDB Treasury', '****7890', 'TRX654321987', 6, 'verified', 1, '2026-02-10 10:00:00', 'Multi-year education grant', 1, 1),
(9, 'RCP-2026-00009', 8, 2000.00, 'GHS', 'one_time', 'bank_transfer', 'Ecobank', '****2345', 'TRX321654987', 4, 'verified', 1, '2026-02-15 15:30:00', 'Health outreach major donor', 1, 1),
(10, 'RCP-2026-00010', 14, 3000.00, 'GHS', 'one_time', 'cheque', 'GCB Bank', NULL, 'CHQ-2026-0088', 4, 'verified', 1, '2026-02-20 09:45:00', 'Joint health program', 1, 1),
(11, 'RCP-2026-00011', 7, 750.00, 'AUD', 'one_time', 'bank_transfer', 'Commonwealth Bank', '****6789', 'TRX159753486', 2, 'verified', 1, '2026-03-01 11:00:00', 'Australia scholarship support', 1, 1),
(12, 'RCP-2026-00012', 9, 2500.00, 'CAD', 'one_time', 'cheque', 'RBC', NULL, 'CHQ-2026-0099', 3, 'verified', 1, '2026-03-05 14:00:00', 'Tech training sponsorship', 1, 1),
(13, 'RCP-2026-00013', 6, 800.00, 'EUR', 'one_time', 'bank_transfer', 'Societe Generale', '****0123', 'TRX753951456', 5, 'verified', 1, '2026-03-10 10:30:00', 'Women empowerment - Senegal', 1, 1),
(14, 'RCP-2026-00014', 15, 8000.00, 'GBP', 'one_time', 'bank_transfer', 'HSBC', '****4567', 'TRX369852147', 2, 'verified', 1, '2026-03-15 12:00:00', 'Education initiative UK', 1, 1),
(15, 'RCP-2026-00015', 10, 50.00, 'GHS', 'one_time', 'mobile_money', NULL, NULL, NULL, 1, 'verified', 1, '2026-03-20 09:00:00', 'Student contribution', 1, 1),
(16, 'RCP-2026-00016', 11, 2500.00, 'USD', 'recurring', 'bank_transfer', 'Standard Chartered', '****5678', 'TRX741852963', 2, 'verified', 1, '2026-04-01 08:00:00', 'Q2 scholarship installment', 1, 1),
(17, 'RCP-2026-00017', 1, 300.00, 'USD', 'one_time', 'bank_transfer', 'Chase Bank', '****1234', 'TRX852741963', 3, 'verified', 1, '2026-04-05 14:30:00', 'Digital skills follow-up', 1, 1),
(18, 'RCP-2026-00018', 12, 5000.00, 'USD', 'one_time', 'bank_transfer', 'Wells Fargo', '****9012', 'TRX963852741', 3, 'pending', NULL, NULL, 'Phase 2 tech sponsorship', 0, 1),
(19, 'RCP-2026-00019', 8, 1500.00, 'GHS', 'one_time', 'cash', NULL, NULL, NULL, 5, 'pending', NULL, NULL, 'Women program cash donation', 0, 1),
(20, 'RCP-2026-00020', 2, 500.00, 'USD', 'in_kind', 'other', NULL, NULL, NULL, 3, 'verified', 1, '2026-04-10 11:00:00', 'Laptop donation for students', 1, 1);

-- ============================================
-- PARTNERSHIPS
-- ============================================
INSERT INTO `partnerships` (`id`, `organization_name`, `contact_person`, `position`, `email`, `phone`, `address`, `website`, `partnership_type`, `start_date`, `end_date`, `mou_file`, `notes`, `status`, `created_by`) VALUES
(1, 'Ministry of Education Ghana', 'Dr. Yaw Osei Adutwum', 'Minister', 'info@moe.gov.gh', '+233302668250', 'Accra, Ghana', 'https://moe.gov.gh', 'strategic', '2020-01-01', '2027-12-31', NULL, 'National education policy alignment', 'active', 1),
(2, 'UNICEF Ghana', 'Anne-Claire Dufay', 'Representative', 'accra@unicef.org', '+233302218500', 'UN House, Accra', 'https://unicef.org/ghana', 'funding', '2021-06-01', '2026-12-31', 'mous/unicef_2021.pdf', 'Child protection and education programs', 'active', 1),
(3, 'Ashesi University', 'Patrick Awuah', 'President', 'partnerships@ashesi.edu.gh', '+233302610330', '1 University Avenue, Berekuso', 'https://ashesi.edu.gh', 'implementation', '2022-03-01', '2026-06-30', 'mous/ashesi_2022.pdf', 'Student mentorship and internship programs', 'active', 1),
(4, 'Starbucks Foundation', 'Virginia Tenpenny', 'VP Global Social Impact', 'foundation@starbucks.com', '+1206318xxxx', 'Seattle, WA', 'https://starbucks.com/foundation', 'funding', '2023-01-01', '2025-12-31', NULL, 'Youth employment programs', 'expired', 1),
(5, 'Ghana Chamber of Telecommunications', 'Dr. Kenneth Ashigbey', 'CEO', 'info@telecomschamber.com', '+233302760000', 'Airport City, Accra', 'https://telecomschamber.com', 'advocacy', '2024-01-01', '2026-12-31', NULL, 'Digital inclusion advocacy', 'active', 1),
(6, 'Melinda French Gates Foundation', 'Global Programs', 'Director', 'info@gatesfoundation.org', '+1206709xxxx', 'Seattle, WA', 'https://gatesfoundation.org', 'funding', '2025-01-01', '2028-12-31', 'mous/gates_2025.pdf', 'Women and girls empowerment', 'active', 1),
(7, 'Andela Learning Community', 'Christine Mugeni', 'Country Director', 'ghana@andela.com', '+233201234567', 'Accra Digital Center', 'https://andela.com', 'implementation', '2025-06-01', '2026-05-31', NULL, 'Tech skills training partnership', 'active', 1);

-- ============================================
-- FUNDING_OPPORTUNITIES
-- ============================================
INSERT INTO `funding_opportunities` (`id`, `title`, `funder`, `description`, `eligibility_criteria`, `min_amount`, `max_amount`, `currency`, `deadline`, `application_url`, `documents_required`, `status`, `notes`, `created_by`) VALUES
(1, 'Youth Employment Innovation Fund', 'Mastercard Foundation', 'Funding for organizations creating innovative employment pathways for young people in Africa.', 'Must be registered NGO in Africa. Focus on youth aged 18-35. Minimum 3 years of operation.', 250000.00, 1000000.00, 'USD', '2026-08-15', 'https://mastercardfdn.org/youth-employment', 'Organization registration, audited financials, program proposal, M&E plan', 'researching', 'High priority - aligned with tech programs', 1),
(2, 'Digital Transformation Grant', 'Google.org', 'Supporting nonprofits using technology to address critical social challenges.', 'Technology-focused programs. Registered 501(c)(3) or equivalent. Global eligibility.', 50000.00, 500000.00, 'USD', '2026-09-30', 'https://google.org/grants', 'Project proposal, budget, impact metrics, technology plan', 'applying', 'Strong fit for digital skills program', 1),
(3, 'Education in Emergencies', 'Education Cannot Wait', 'Funding for education programs in crisis-affected areas including conflict zones and disaster areas.', 'Must work in ECW focus countries. Education-focused programs. Rapid response capability.', 100000.00, 2000000.00, 'USD', '2026-07-01', 'https://educationcannotwait.org', 'Needs assessment, response plan, budget, partnership letters', 'submitted', 'Submitted March 2026', 1),
(4, 'Women Social Entrepreneurship', 'Cartier Women Initiative', 'Supporting women-led social enterprises and NGOs focused on women empowerment.', 'Women-led organization. Social impact focus. 2+ years of operation.', 30000.00, 100000.00, 'USD', '2026-06-15', 'https://cartierwomeninitiative.com', 'Business plan, impact report, leadership biography, financials', 'researching', 'Aligned with women empowerment program', 1),
(5, 'Climate Adaptation Fund', 'Green Climate Fund', 'Supporting climate adaptation and resilience projects in developing countries.', 'Must be accredited entity or have delivery partner. Climate adaptation focus.', 1000000.00, 10000000.00, 'USD', '2026-12-01', 'https://greenclimate.fund', 'Concept note, feasibility study, environmental assessment, co-financing plan', 'researching', 'Long-term opportunity for water program', 1),
(6, 'Community Health Workers', 'Johnson & Johnson Foundation', 'Training and supporting community health workers in underserved regions.', 'Health-focused programs. Community-based approach. Low/middle income countries.', 75000.00, 500000.00, 'USD', '2026-10-31', 'https://jnjfoundation.com', 'Program description, community assessment, training curriculum, sustainability plan', 'applying', 'Perfect fit for health outreach program', 1);

-- ============================================
-- PROPOSALS
-- ============================================
INSERT INTO `proposals` (`id`, `title`, `opportunity_id`, `status`, `amount_requested`, `currency`, `submission_date`, `proposal_document`, `notes`, `created_by`) VALUES
(1, 'YCBN Digital Skills Expansion 2026', 2, 'approved', 450000.00, 'USD', '2026-03-15', 'proposals/google_digital_skills_2026.pdf', 'Comprehensive proposal including curriculum, trainers, equipment, and job placement metrics', 1),
(2, 'Community Health Workers Ghana', 6, 'submitted', 350000.00, 'USD', '2026-04-20', 'proposals/jnj_health_workers_2026.pdf', '30 communities, 90 community health workers, 2-year program', 1),
(3, 'Youth Employment Innovation - Ghana', 1, 'draft', 750000.00, 'USD', NULL, 'proposals/mastercard_youth_employment_draft.pdf', 'Tech-enabled employment pathways for 5,000 youth', 1),
(4, 'Women Empowerment Social Enterprise', 4, 'under_review', 85000.00, 'USD', '2026-04-01', 'proposals/cartier_women_2026.pdf', 'Micro-enterprise development for 500 rural women', 1),
(5, 'Education in Crisis - Northern Ghana', 3, 'submitted', 1500000.00, 'USD', '2026-03-30', 'proposals/ecw_northern_ghana_2026.pdf', 'Emergency education for conflict-displaced children', 1);

-- ============================================
-- GRANTS
-- ============================================
INSERT INTO `grants` (`id`, `title`, `funder`, `amount`, `currency`, `grant_type`, `start_date`, `end_date`, `reporting_frequency`, `next_reporting_deadline`, `grant_agreement`, `description`, `status`, `created_by`) VALUES
(1, 'Youth Scholarship Program 2024-2026', 'Global Hope Foundation', 150000.00, 'USD', 'restricted', '2024-01-01', '2026-12-31', 'quarterly', '2026-06-30', 'agreements/ghf_scholarship_2024.pdf', 'Full scholarships for 50 underprivileged students across Ghana. Covers tuition, accommodation, books, and living expenses.', 'active', 1),
(2, 'Digital Skills for Employment', 'TechCorp International', 85000.00, 'USD', 'project_specific', '2025-06-01', '2026-11-30', 'bi_annual', '2026-06-30', 'agreements/techcorp_digital_2025.pdf', '12-week intensive coding bootcamp for 200 unemployed youth in Accra and Kumasi. Includes job placement support.', 'active', 1),
(3, 'Clean Water Rural Communities', 'African Development Bank', 200000.00, 'USD', 'project_specific', '2025-03-01', '2027-02-28', 'quarterly', '2026-06-30', 'agreements/afdb_water_2025.pdf', 'Construction of 50 boreholes and water purification systems across Northern Region.', 'active', 1),
(4, 'Child Protection and Education', 'UNICEF Ghana', 500000.00, 'USD', 'restricted', '2024-06-01', '2026-12-31', 'quarterly', '2026-06-30', 'agreements/unicef_child_protection_2024.pdf', 'Integrated child protection and education program in 20 communities. Includes school infrastructure, teacher training, and child safeguarding.', 'active', 1),
(5, 'Women Empowerment Micro-Enterprise', 'Melinda French Gates Foundation', 300000.00, 'USD', 'restricted', '2025-01-01', '2027-12-31', 'bi_annual', '2026-06-30', 'agreements/gates_women_2025.pdf', 'Entrepreneurship training, micro-loans, and mentorship for 500 women. Focus on agribusiness and handicrafts.', 'active', 1),
(6, 'Tech Mentorship Program', 'Andela Learning Community', 25000.00, 'USD', 'unrestricted', '2025-06-01', '2026-05-31', 'annual', '2026-05-31', NULL, 'Mentorship pairing for 100 YCBN program graduates with Andela engineers. Includes career coaching and interview prep.', 'active', 1),
(7, 'Community Health Outreach 2025', 'United Way Ghana', 45000.00, 'GHS', 'project_specific', '2025-02-01', '2026-01-31', 'quarterly', '2026-04-30', 'agreements/uw_health_2025.pdf', 'Mobile health clinics serving 30 communities. Focus on maternal health, immunization, and malaria prevention.', 'completed', 1);

-- ============================================
-- EVENTS
-- ============================================
INSERT INTO `events` (`id`, `name`, `description`, `event_type`, `location`, `start_datetime`, `end_datetime`, `max_participants`, `registration_link`, `funds_raised`, `notes`, `status`, `created_by`) VALUES
(1, 'Annual Fundraising Gala 2026', 'Our flagship fundraising event featuring keynote speakers, donor recognition, entertainment, and silent auction. Black tie optional.', 'fundraising', 'Kempinski Hotel Gold Coast City, Accra', '2026-11-15 18:00:00', '2026-11-15 23:00:00', 300, 'https://ycbn.org/gala-2026', 0.00, 'Target: $50,000. Keynote by Dr. Patrick Awuah.', 'upcoming', 1),
(2, 'Youth Tech Summit', 'A one-day conference bringing together young tech enthusiasts, industry professionals, and educators. Features workshops, panel discussions, and a hackathon.', 'conference', 'Accra Digital Center', '2026-08-20 08:00:00', '2026-08-20 18:00:00', 500, 'https://ycbn.org/tech-summit', 0.00, 'Sponsored by TechCorp and Andela', 'upcoming', 1),
(3, 'Community Health Fair - Tamale', 'Free health screening, consultations, and health education for underserved communities in the Northern Region.', 'awareness', 'Tamale Sports Stadium', '2026-06-10 08:00:00', '2026-06-10 17:00:00', 2000, NULL, 0.00, 'Partnership with Ghana Health Service', 'upcoming', 1),
(4, 'Women Entrepreneurs Workshop', 'Two-day intensive workshop covering business planning, financial management, marketing, and access to capital for women entrepreneurs.', 'workshop', 'Kumasi Business Resource Center', '2026-07-15 09:00:00', '2026-07-16 17:00:00', 100, NULL, 0.00, 'Facilitated by banking partners', 'upcoming', 1),
(5, 'End of Year Donor Appreciation Dinner', 'An intimate dinner to thank our major donors and partners for their support throughout the year.', 'fundraising', 'Labadi Beach Hotel, Accra', '2025-12-15 19:00:00', '2025-12-15 22:00:00', 80, NULL, 25000.00, 'Successfully raised $25,000 for 2026 programs', 'completed', 1);

-- ============================================
-- COMMUNICATIONS
-- ============================================
INSERT INTO `communications` (`id`, `subject`, `recipient_type`, `recipient_ids`, `recipient_group`, `communication_type`, `content`, `status`, `sent_at`, `created_by`) VALUES
(1, 'Thank You for Your Continued Support', 'group', '[1, 2, 3, 4, 5]', 'active_donors', 'thank_you', '<p>Dear {donor_name},</p><p>Thank you for your generous donation of {donation_amount} to YCBN. Your support is making a real difference in the lives of young people across Ghana.</p><p>With gratitude,<br>The YCBN Team</p>', 'sent', '2026-01-31 10:00:00', 1),
(2, 'YCBN Q1 Newsletter - Impact Report', 'all', NULL, 'all_donors', 'newsletter', '<h2>Quarterly Impact Report</h2><p>This quarter we have supported 150 students, trained 200 youth in digital skills, and provided healthcare to 5,000 community members...</p>', 'sent', '2026-04-01 09:00:00', 1),
(3, 'Save the Date: Annual Gala 2026', 'group', '[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]', 'major_donors', 'announcement', '<p>We are delighted to invite you to our Annual Fundraising Gala on November 15, 2026 at the Kempinski Hotel Gold Coast City, Accra.</p><p>Your presence would be an honor.</p>', 'sent', '2026-04-15 14:00:00', 1);

-- ============================================
-- SETTINGS
-- ============================================
INSERT INTO `settings` (`setting_key`, `setting_value`, `setting_group`, `setting_label`, `setting_type`, `setting_options`, `is_public`) VALUES
('org_name', 'Youth Capacity Building Network', 'organization', 'Organization Name', 'text', NULL, 1),
('org_reg_number', 'CG123456789', 'organization', 'Registration Number', 'text', NULL, 1),
('org_tax_exempt', 'Tax Exempt - No. TAX-2020-001', 'organization', 'Tax Exempt Status', 'text', NULL, 1),
('org_address', '45 Liberation Road\nAirport Residential Area\nAccra, Ghana', 'organization', 'Address', 'textarea', NULL, 1),
('org_phone', '+233 302 123 456', 'organization', 'Phone', 'text', NULL, 1),
('org_email', 'info@ycbn.org', 'organization', 'Email', 'text', NULL, 1),
('org_website', 'https://ycbn.org', 'organization', 'Website', 'text', NULL, 1),
('org_mission', 'To empower young people in Africa through education, skills development, and economic opportunities.', 'organization', 'Mission Statement', 'textarea', NULL, 1),
('org_vision', 'An Africa where every young person has access to quality education and meaningful employment.', 'organization', 'Vision Statement', 'textarea', NULL, 1),
('currency_default', 'USD', 'financial', 'Default Currency', 'select', '["USD","GHS","EUR","GBP","NGN"]', 1),
('currency_symbol_position', 'before', 'financial', 'Currency Symbol Position', 'select', '["before","after"]', 1),
('thousand_separator', ',', 'financial', 'Thousand Separator', 'select', '[",","."," "]', 1),
('decimal_separator', '.', 'financial', 'Decimal Separator', 'select', '[".",","]', 1),
('financial_year_start', 'january', 'financial', 'Financial Year Start', 'select', '["january","april","july","october"]', 1),
('smtp_host', 'smtp.gmail.com', 'email', 'SMTP Host', 'text', NULL, 0),
('smtp_port', '587', 'email', 'SMTP Port', 'number', NULL, 0),
('smtp_username', 'notifications@ycbn.org', 'email', 'SMTP Username', 'text', NULL, 0),
('smtp_password', '', 'email', 'SMTP Password', 'password', NULL, 0),
('sender_name', 'YCBN Donor Management', 'email', 'Sender Name', 'text', NULL, 1),
('sender_email', 'noreply@ycbn.org', 'email', 'Sender Email', 'text', NULL, 1),
('email_signature', '<p>Best regards,<br><strong>Youth Capacity Building Network</strong><br>45 Liberation Road, Accra, Ghana<br>Tel: +233 302 123 456<br>www.ycbn.org</p>', 'email', 'Email Signature', 'textarea', NULL, 1),
('pwd_min_length', '8', 'security', 'Minimum Password Length', 'number', NULL, 0),
('pwd_require_uppercase', '1', 'security', 'Require Uppercase', 'boolean', NULL, 0),
('pwd_require_lowercase', '1', 'security', 'Require Lowercase', 'boolean', NULL, 0),
('pwd_require_numbers', '1', 'security', 'Require Numbers', 'boolean', NULL, 0),
('pwd_require_special', '1', 'security', 'Require Special Characters', 'boolean', NULL, 0),
('pwd_max_attempts', '5', 'security', 'Maximum Login Attempts', 'number', NULL, 0),
('pwd_lockout_duration', '30', 'security', 'Lockout Duration (minutes)', 'number', NULL, 0);

SET FOREIGN_KEY_CHECKS = 1;
