INSERT INTO users (full_name, email, role, status)
VALUES
('Alex', 'Alex@company.com', 'Analyst', 'Active'),
('Kusum', 'Kusum@company.com', 'Responder', 'Active'),
('Chandra', 'Chandra@company.com', 'Investigator', 'Active'),
('Rachel', 'Rachel@company.com', 'Admin', 'Active'),
('Liul', 'liul@company.com', 'Analyst', 'Active'),
('Phibi', 'Phibi@company.com', 'Responder', 'Active');

INSERT INTO playbook (name, category, description)
VALUES
('Phishing Response', 'Email Security',
 'Procedure for investigating phishing emails'),

('Malware Response', 'Malware',
 'Procedure for containing and investigating malware'),

('Ransomware Response', 'Ransomware',
 'Procedure for responding to ransomware attacks'),

('DDoS Response', 'Network',
 'Procedure for detecting and mitigating DDoS attacks'),

('Unauthorized Access', 'Account Security',
 'Procedure for investigating suspicious account access');


 
INSERT INTO asset
(asset_name, asset_type, ip_address, owner, criticality)
VALUES
('Web Server 01', 'Server', '192.168.1.10', 'IT Department', 'High'),

('Database Server 01', 'Server', '192.168.1.20', 'Database Team', 'Critical'),

('HR Laptop 01', 'Endpoint', '192.168.1.101', 'HR Department', 'Medium'),

('Finance Laptop 01', 'Endpoint', '192.168.1.102', 'Finance Department', 'High'),

('Corporate Firewall', 'Network Device', '192.168.1.1', 'Network Team', 'Critical'),

('Email Application', 'Application', '192.168.1.50', 'IT Department', 'High');




INSERT INTO incident
(title, description, severity, status, reported_date, playbook_id)
VALUES
(
    'Phishing Email Attack',
    'Employee received a suspicious email containing a malicious link.',
    'High',
    'In Progress',
    '2026-08-01 09:30:00',
    1
),

(
    'Malware Detected on HR Laptop',
    'Malware was detected on an HR employee laptop.',
    'High',
    'Open',
    '2026-08-02 14:15:00',
    2
),

(
    'Ransomware Infection',
    'Several files were encrypted by ransomware.',
    'Critical',
    'In Progress',
    '2026-08-03 10:00:00',
    3
),

(
    'DDoS Attack',
    'Web server experienced a large volume of malicious traffic.',
    'Critical',
    'Resolved',
    '2026-08-04 16:20:00',
    4
),

(
    'Suspicious Login',
    'Multiple login attempts were detected from an unusual location.',
    'Medium',
    'Closed',
    '2026-08-05 11:45:00',
    5
);




INSERT INTO investigation
(incident_id, lead_investigator, start_date, status)
VALUES
(1, 3, '2026-08-01 10:00:00', 'In Progress'),
(2, 3, '2026-08-02 15:00:00', 'In Progress'),
(3, 3, '2026-08-03 11:00:00', 'In Progress'),
(4, 3, '2026-08-04 17:00:00', 'Completed'),
(5, 3, '2026-08-05 12:30:00', 'Completed');




INSERT INTO evidence
(investigation_id, description, type, collected_date)
VALUES
(1, 'Original phishing email and email headers', 'Log',
 '2026-08-01 10:30:00'),

(1, 'Screenshot of malicious website', 'Screenshot',
 '2026-08-01 11:00:00'),

(2, 'Antivirus detection logs', 'Log',
 '2026-08-02 15:30:00'),

(2, 'Memory capture from infected laptop', 'Memory Dump',
 '2026-08-02 16:00:00'),

(3, 'Encrypted files from affected endpoint', 'Disk Image',
 '2026-08-03 12:00:00'),

(4, 'Firewall traffic logs', 'Log',
 '2026-08-04 17:30:00'),

(5, 'Authentication logs', 'Log',
 '2026-08-05 13:00:00');



INSERT INTO response_action
(user_id, investigation_id, description, status, performed_date)
VALUES
(2, 1, 'Blocked the malicious email sender',
 'Completed', '2026-08-01 12:00:00'),

(2, 2, 'Isolated the infected laptop from the network',
 'Completed', '2026-08-02 16:30:00'),

(2, 3, 'Disconnected the affected endpoint from the network',
 'Completed', '2026-08-03 12:30:00'),

(2, 4, 'Blocked malicious IP addresses at the firewall',
 'Completed', '2026-08-04 18:00:00'),

(6, 3, 'Started backup restoration process',
 'In Progress', '2026-08-03 14:00:00'),

(6, 5, 'Disabled the suspicious user account',
 'Completed', '2026-08-05 14:00:00');





INSERT INTO user_incident
(user_id, incident_id, assigned_date)
VALUES
(1, 1, '2026-08-01 09:45:00'),
(2, 1, '2026-08-01 10:00:00'),

(1, 2, '2026-08-02 14:30:00'),
(2, 2, '2026-08-02 15:00:00'),

(3, 3, '2026-08-03 11:00:00'),
(2, 3, '2026-08-03 11:30:00'),
(6, 3, '2026-08-03 12:00:00'),

(2, 4, '2026-08-04 17:00:00'),

(1, 5, '2026-08-05 12:00:00');



INSERT INTO incident_asset
(incident_id, asset_id, impact_level)
VALUES
(1, 6, 'High'),
(1, 3, 'Medium'),

(2, 3, 'High'),

(3, 4, 'Critical'),
(3, 2, 'High'),

(4, 1, 'Critical'),
(4, 5, 'Critical'),

(5, 2, 'Medium');
 

 
