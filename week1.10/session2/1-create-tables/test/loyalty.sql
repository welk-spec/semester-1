PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS rewards;

CREATE TABLE rewards (
    reward_id      INTEGER PRIMARY KEY,
    name           TEXT NOT NULL,
    points_cost    INTEGER NOT NULL,
    tier_required  TEXT NOT NULL CHECK (tier_required IN ('Bronze', 'Silver', 'Gold'))
);

SELECT * FROM rewards;

CREATE TABLE loyalty_accounts (
    account_id    INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL UNIQUE,
    email         TEXT NOT NULL,
    date_created  TEXT NOT NULL,
    tier          TEXT NOT NULL DEFAULT 'Bronze' CHECK (tier IN ('Bronze', 'Silver', 'Gold')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE reward_transactions (
    order_id     INTEGER NOT NULL,
    reward_id    INTEGER NOT NULL,
    points_cost  INTEGER NOT NULL,
    PRIMARY KEY (reward_id, order_id),
    FOREIGN KEY (reward_id) REFERENCES rewards(reward_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);