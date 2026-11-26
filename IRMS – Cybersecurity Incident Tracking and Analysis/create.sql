CREATE TABLE users (
user_id SERIAL PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
role VARCHAR(20) NOT NULL,
status VARCHAR(20) NOT NULL
);

CREATE TABLE playbook (
playbook_id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
category VARCHAR(50),
description VARCHAR(500)
);

CREATE TABLE asset (
asset_id SERIAL PRIMARY KEY,
asset_name VARCHAR(100) NOT NULL,
asset_type VARCHAR(50) NOT NULL,
ip_address VARCHAR(45),
owner VARCHAR(100),
criticality VARCHAR(20)
);

CREATE TABLE incident (
incident_id SERIAL PRIMARY KEY,
title VARCHAR(200) NOT NULL,
description VARCHAR(1000),
severity VARCHAR(20),
status VARCHAR(20),
reported_date TIMESTAMP NOT NULL,
playbook_id INT NOT NULL,


FOREIGN KEY (playbook_id)
    REFERENCES playbook(playbook_id)

);

CREATE TABLE investigation (
investigation_id SERIAL PRIMARY KEY,
incident_id INT NOT NULL UNIQUE,
lead_investigator INT,
start_date TIMESTAMP,
status VARCHAR(20),

FOREIGN KEY (incident_id)
    REFERENCES incident(incident_id),

FOREIGN KEY (lead_investigator)
    REFERENCES users(user_id)

);

CREATE TABLE evidence (
evidence_id SERIAL PRIMARY KEY,
investigation_id INT NOT NULL,
description VARCHAR(500),
type VARCHAR(50),
collected_date TIMESTAMP,

FOREIGN KEY (investigation_id)
    REFERENCES investigation(investigation_id)

);

CREATE TABLE response_action (
    action_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    investigation_id INT NOT NULL,
    description VARCHAR(500),
    status VARCHAR(20),
    performed_date TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (investigation_id)
        REFERENCES investigation(investigation_id)
);

CREATE TABLE user_incident (
user_id INT NOT NULL,
incident_id INT NOT NULL,
assigned_date TIMESTAMP,

PRIMARY KEY (user_id, incident_id),

FOREIGN KEY (user_id)
    REFERENCES users(user_id),

FOREIGN KEY (incident_id)
    REFERENCES incident(incident_id)

);

CREATE TABLE incident_asset (
incident_id INT NOT NULL,
asset_id INT NOT NULL,
impact_level VARCHAR(20),

PRIMARY KEY (incident_id, asset_id),

FOREIGN KEY (incident_id)
    REFERENCES incident(incident_id),

FOREIGN KEY (asset_id)
    REFERENCES asset(asset_id)

);

