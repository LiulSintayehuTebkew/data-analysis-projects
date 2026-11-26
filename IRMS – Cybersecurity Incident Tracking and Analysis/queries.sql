-- IRMS Data Analysis Queries (PostgreSQL)
-- Based on the supplied create.sql and insert.sql files.

-- 1. Overall incident KPIs
SELECT
    COUNT(*) AS total_incidents,
    COUNT(*) FILTER (WHERE status = 'Open') AS open_incidents,
    COUNT(*) FILTER (WHERE status = 'In Progress') AS in_progress_incidents,
    COUNT(*) FILTER (WHERE status = 'Resolved') AS resolved_incidents,
    COUNT(*) FILTER (WHERE status = 'Closed') AS closed_incidents,
    COUNT(*) FILTER (WHERE severity = 'Critical') AS critical_incidents,
    COUNT(*) FILTER (WHERE severity = 'High') AS high_incidents
FROM incident;

-- 2. Incident counts by severity and status
SELECT severity, status, COUNT(*) AS incident_count
FROM incident
GROUP BY severity, status
ORDER BY severity, status;

-- 3. Incident register with response playbook
SELECT i.incident_id, i.title, i.severity, i.status, i.reported_date,
       p.name AS playbook_name, p.category AS playbook_category
FROM incident i
JOIN playbook p ON p.playbook_id = i.playbook_id
ORDER BY i.reported_date;

-- 4. Incidents handled by each playbook
SELECT p.name AS playbook_name, p.category,
       COUNT(i.incident_id) AS incident_count,
       COUNT(i.incident_id) FILTER (WHERE i.severity = 'Critical') AS critical_count,
       COUNT(i.incident_id) FILTER (WHERE i.status IN ('Open', 'In Progress')) AS active_count
FROM playbook p
LEFT JOIN incident i ON i.playbook_id = p.playbook_id
GROUP BY p.playbook_id, p.name, p.category
ORDER BY incident_count DESC;

-- 5. Assets affected and their impact
SELECT a.asset_name, a.asset_type, a.criticality,
       COUNT(ia.incident_id) AS incident_count,
       COUNT(*) FILTER (WHERE ia.impact_level = 'Critical') AS critical_impact_count,
       COUNT(*) FILTER (WHERE ia.impact_level = 'High') AS high_impact_count
FROM asset a
LEFT JOIN incident_asset ia ON ia.asset_id = a.asset_id
GROUP BY a.asset_id, a.asset_name, a.asset_type, a.criticality
ORDER BY incident_count DESC, a.asset_name;

-- 6. Incident and affected asset details
SELECT i.incident_id, i.title AS incident_title, i.severity,
       a.asset_name, a.asset_type, a.criticality AS asset_criticality,
       ia.impact_level
FROM incident_asset ia
JOIN incident i ON i.incident_id = ia.incident_id
JOIN asset a ON a.asset_id = ia.asset_id
ORDER BY i.incident_id;

-- 7. Evidence count by incident and evidence type
SELECT i.incident_id, i.title,
       COUNT(e.evidence_id) AS total_evidence,
       COUNT(e.evidence_id) FILTER (WHERE e.type = 'Log') AS logs,
       COUNT(e.evidence_id) FILTER (WHERE e.type = 'Memory Dump') AS memory_dumps,
       COUNT(e.evidence_id) FILTER (WHERE e.type = 'Disk Image') AS disk_images,
       COUNT(e.evidence_id) FILTER (WHERE e.type = 'Screenshot') AS screenshots
FROM incident i
LEFT JOIN investigation inv ON inv.incident_id = i.incident_id
LEFT JOIN evidence e ON e.investigation_id = inv.investigation_id
GROUP BY i.incident_id, i.title
ORDER BY i.incident_id;

-- 8. Response actions by responder and status
SELECT u.full_name AS responder, u.role, ra.status AS action_status,
       COUNT(*) AS action_count
FROM response_action ra
JOIN users u ON u.user_id = ra.user_id
GROUP BY u.user_id, u.full_name, u.role, ra.status
ORDER BY responder, action_status;

-- 9. Assigned incident workload by user
SELECT u.full_name, u.role, COUNT(ui.incident_id) AS assigned_incidents
FROM users u
LEFT JOIN user_incident ui ON ui.user_id = u.user_id
GROUP BY u.user_id, u.full_name, u.role
ORDER BY assigned_incidents DESC, u.full_name;

-- 10. Investigation status and lead investigator
SELECT inv.investigation_id, i.incident_id, i.title,
       inv.status AS investigation_status,
       u.full_name AS lead_investigator, inv.start_date
FROM investigation inv
JOIN incident i ON i.incident_id = inv.incident_id
LEFT JOIN users u ON u.user_id = inv.lead_investigator
ORDER BY inv.start_date;

-- 11. High and critical incidents that remain active
SELECT incident_id, title, severity, status, reported_date
FROM incident