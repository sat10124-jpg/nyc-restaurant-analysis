PRAGMA foreign_keys = ON;

CREATE TABLE restaurant (
    restaurant_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    borough TEXT NOT NULL CHECK (
        borough IN ('Bronx', 'Brooklyn', 'Manhattan', 'Queens', 'Staten Island')
    )
);

CREATE TABLE inspection (
    inspection_id INTEGER PRIMARY KEY,
    restaurant_id INTEGER NOT NULL REFERENCES restaurant(restaurant_id),
    inspected_on TEXT NOT NULL CHECK (
        date(inspected_on, '+0 days') IS inspected_on
    ),
    score INTEGER NOT NULL CHECK (score >= 0)
);

CREATE TABLE violation_type (
    code TEXT PRIMARY KEY,
    category TEXT NOT NULL,
    critical INTEGER NOT NULL CHECK (critical IN (0, 1))
);

CREATE TABLE inspection_violation (
    inspection_id INTEGER NOT NULL REFERENCES inspection(inspection_id),
    code TEXT NOT NULL REFERENCES violation_type(code),
    PRIMARY KEY (inspection_id, code)
);

CREATE INDEX inspection_restaurant_date
    ON inspection (restaurant_id, inspected_on, inspection_id);
