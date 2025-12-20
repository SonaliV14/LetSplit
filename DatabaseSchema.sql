
---- LetSplit - A SPLITWISE STYLE APPLICATION - DATABASE SCHEMA  ----

-- USERS

CREATE TABLE users (
    user_id        VARCHAR(50) PRIMARY KEY,
    username       VARCHAR(100) NOT NULL,
    email          VARCHAR(150) UNIQUE NOT NULL,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- GROUPS

CREATE TABLE groups (
    group_id       VARCHAR(50) PRIMARY KEY,
    group_name     VARCHAR(150) NOT NULL,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- GROUP MEMBERS

CREATE TABLE group_members (
    group_id   VARCHAR(50) NOT NULL,
    user_id    VARCHAR(50) NOT NULL,
    PRIMARY KEY (group_id, user_id),
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id)  REFERENCES users(user_id) ON DELETE CASCADE
);

-- EXPENSES

CREATE TABLE expenses (
    expense_id          VARCHAR(50) PRIMARY KEY,
    group_id            VARCHAR(50) NOT NULL,
    expense_name        VARCHAR(150) NOT NULL,
    expense_description TEXT,
    amount              DECIMAL(10,2) NOT NULL,
    paid_user_id        VARCHAR(50) NOT NULL,
    split_type          VARCHAR(20) NOT NULL CHECK (split_type IN ('EQUAL', 'EXACT', 'PERCENTAGE')),
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (paid_user_id) REFERENCES users(user_id)
);

-- SPLITS

CREATE TABLE splits (
    split_id    VARCHAR(50) PRIMARY KEY,
    expense_id  VARCHAR(50) NOT NULL,
    user_id     VARCHAR(50) NOT NULL,
    amount      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (expense_id) REFERENCES expenses(expense_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- USER BALANCES (Net balance per group)

CREATE TABLE user_balances (
    group_id   VARCHAR(50) NOT NULL,
    user_id    VARCHAR(50) NOT NULL,
    balance    DECIMAL(10,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (group_id, user_id),
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id)  REFERENCES users(user_id) ON DELETE CASCADE
);

-- DEBTS (Simplified debts)

CREATE TABLE debts (
    group_id       VARCHAR(50) NOT NULL,
    from_user_id   VARCHAR(50) NOT NULL,
    to_user_id     VARCHAR(50) NOT NULL,
    amount         DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (group_id, from_user_id, to_user_id),
    FOREIGN KEY (group_id)     REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (from_user_id) REFERENCES users(user_id),
    FOREIGN KEY (to_user_id)   REFERENCES users(user_id)
);

-- SETTLEMENTS

CREATE TABLE settlements (
    settlement_id   VARCHAR(50) PRIMARY KEY,
    group_id        VARCHAR(50) NOT NULL,
    from_user_id    VARCHAR(50) NOT NULL,
    to_user_id      VARCHAR(50) NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    settled_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (from_user_id) REFERENCES users(user_id),
    FOREIGN KEY (to_user_id)   REFERENCES users(user_id)
);


-- NOTIFICATIONS (Observer Pattern)

CREATE TABLE notifications (
    notification_id VARCHAR(50) PRIMARY KEY,
    user_id         VARCHAR(50) NOT NULL,
    message         TEXT NOT NULL,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read         BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);



---- LetSplit - A SPLITWISE STYLE APPLICATION - DATABASE SCHEMA  ----

-- USERS

CREATE TABLE users (
    user_id        VARCHAR(50) PRIMARY KEY,
    username       VARCHAR(100) NOT NULL,
    email          VARCHAR(150) UNIQUE NOT NULL,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- GROUPS

CREATE TABLE groups (
    group_id       VARCHAR(50) PRIMARY KEY,
    group_name     VARCHAR(150) NOT NULL,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- GROUP MEMBERS

CREATE TABLE group_members (
    group_id   VARCHAR(50) NOT NULL,
    user_id    VARCHAR(50) NOT NULL,
    PRIMARY KEY (group_id, user_id),
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id)  REFERENCES users(user_id) ON DELETE CASCADE
);

-- EXPENSES

CREATE TABLE expenses (
    expense_id          VARCHAR(50) PRIMARY KEY,
    group_id            VARCHAR(50) NOT NULL,
    expense_name        VARCHAR(150) NOT NULL,
    expense_description TEXT,
    amount              DECIMAL(10,2) NOT NULL,
    paid_user_id        VARCHAR(50) NOT NULL,
    split_type          VARCHAR(20) NOT NULL CHECK (split_type IN ('EQUAL', 'EXACT', 'PERCENTAGE')),
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (paid_user_id) REFERENCES users(user_id)
);

-- SPLITS

CREATE TABLE splits (
    split_id    VARCHAR(50) PRIMARY KEY,
    expense_id  VARCHAR(50) NOT NULL,
    user_id     VARCHAR(50) NOT NULL,
    amount      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (expense_id) REFERENCES expenses(expense_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- USER BALANCES (Net balance per group)

CREATE TABLE user_balances (
    group_id   VARCHAR(50) NOT NULL,
    user_id    VARCHAR(50) NOT NULL,
    balance    DECIMAL(10,2) NOT NULL DEFAULT 0,
    PRIMARY KEY (group_id, user_id),
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id)  REFERENCES users(user_id) ON DELETE CASCADE
);

-- DEBTS (Simplified debts)

CREATE TABLE debts (
    group_id       VARCHAR(50) NOT NULL,
    from_user_id   VARCHAR(50) NOT NULL,
    to_user_id     VARCHAR(50) NOT NULL,
    amount         DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (group_id, from_user_id, to_user_id),
    FOREIGN KEY (group_id)     REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (from_user_id) REFERENCES users(user_id),
    FOREIGN KEY (to_user_id)   REFERENCES users(user_id)
);

-- SETTLEMENTS

CREATE TABLE settlements (
    settlement_id   VARCHAR(50) PRIMARY KEY,
    group_id        VARCHAR(50) NOT NULL,
    from_user_id    VARCHAR(50) NOT NULL,
    to_user_id      VARCHAR(50) NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    settled_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (group_id) REFERENCES groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (from_user_id) REFERENCES users(user_id),
    FOREIGN KEY (to_user_id)   REFERENCES users(user_id)
);


-- NOTIFICATIONS (Observer Pattern)

CREATE TABLE notifications (
    notification_id VARCHAR(50) PRIMARY KEY,
    user_id         VARCHAR(50) NOT NULL,
    message         TEXT NOT NULL,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_read         BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

