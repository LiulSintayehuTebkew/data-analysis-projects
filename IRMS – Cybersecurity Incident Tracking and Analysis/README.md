# Incident Response Management System

A PostgreSQL project for recording and managing cybersecurity incidents, investigations, evidence, affected assets, and response actions.

## Features

- Record incidents and their severity and status.
- Link incidents to response playbooks.
- Assign incidents to users.
- Track investigations and lead investigators.
- Record evidence collected during investigations.
- Document response actions.
- Link affected assets to incidents.
- Run SQL queries to explore incident activity and response data.

## Database

The database uses PostgreSQL and includes these tables:

- users
- playbook
- asset
- incident
- investigation
- evidence
- response_action
- user_incident
- incident_asset

## Getting Started

1. Create a PostgreSQL database for the project.
2. Run create.sql to create the tables and relationships.
3. Run insert.sql to add the sample records.
4. Open IRMS_data_analysis_queries.sql in pgAdmin or another PostgreSQL client.
5. Execute the queries individually to explore the data.

Run the SQL files in the order shown above.

## Data Analysis

The analysis queries cover incident counts and severity, incident status, playbook usage, affected assets, evidence, investigations, response actions, and user assignments.


## Notes

The included records are sample data for demonstration and practice. They do not represent real security incidents.

This project was built as a practical exercise in PostgreSQL, relational database design, and cybersecurity incident management.
