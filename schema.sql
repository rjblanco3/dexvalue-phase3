DROP TABLE IF EXISTS transaction_item CASCADE;
DROP TABLE IF EXISTS price_history CASCADE;
DROP TABLE IF EXISTS collection_item CASCADE;
DROP TABLE IF EXISTS transactions CASCADE;
DROP TABLE IF EXISTS collection CASCADE;
DROP TABLE IF EXISTS card CASCADE;
DROP TABLE IF EXISTS card_set CASCADE;
DROP TABLE IF EXISTS app_user CASCADE;

CREATE TABLE app_user (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE card_set (
    set_id SERIAL PRIMARY KEY,
    set_name VARCHAR(150) NOT NULL UNIQUE,
    release_date DATE NOT NULL
);

CREATE TABLE card (
    card_id SERIAL PRIMARY KEY,
    set_id INT NOT NULL,
    card_name VARCHAR(150) NOT NULL,
    card_number VARCHAR(50) NOT NULL,
    rarity VARCHAR(50),
    CONSTRAINT fk_card_set
        FOREIGN KEY (set_id)
        REFERENCES card_set(set_id)
        ON DELETE RESTRICT,
    CONSTRAINT uq_card_set_number
        UNIQUE (set_id, card_number)
);

CREATE TABLE collection (
    collection_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    collection_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_collection_user
        FOREIGN KEY (user_id)
        REFERENCES app_user(user_id)
        ON DELETE CASCADE,
    CONSTRAINT uq_user_collection_name
        UNIQUE (user_id, collection_name)
);

CREATE TABLE collection_item (
    item_id SERIAL PRIMARY KEY,
    collection_id INT NOT NULL,
    card_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    card_condition VARCHAR(20) NOT NULL CHECK (
        card_condition IN (
            'Raw',
            'PSA 1', 'PSA 2', 'PSA 3', 'PSA 4', 'PSA 5',
            'PSA 6', 'PSA 7', 'PSA 8', 'PSA 9', 'PSA 10'
        )
    ),
    CONSTRAINT fk_collectionitem_collection
        FOREIGN KEY (collection_id)
        REFERENCES collection(collection_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_collectionitem_card
        FOREIGN KEY (card_id)
        REFERENCES card(card_id)
        ON DELETE RESTRICT,
    CONSTRAINT uq_collection_card_condition
        UNIQUE (collection_id, card_id, card_condition)
);

CREATE TABLE price_history (
    price_id SERIAL PRIMARY KEY,
    card_id INT NOT NULL,
    market_price NUMERIC(10,2) NOT NULL CHECK (market_price >= 0),
    captured_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source VARCHAR(100),
    CONSTRAINT fk_pricehistory_card
        FOREIGN KEY (card_id)
        REFERENCES card(card_id)
        ON DELETE CASCADE
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    transaction_type VARCHAR(10) NOT NULL CHECK (transaction_type IN ('Trade', 'Sale')),
    transaction_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_value NUMERIC(10,2) CHECK (total_value IS NULL OR total_value >= 0),
    notes TEXT,
    CONSTRAINT fk_transaction_user
        FOREIGN KEY (user_id)
        REFERENCES app_user(user_id)
        ON DELETE CASCADE
);

CREATE TABLE transaction_item (
    transaction_item_id SERIAL PRIMARY KEY,
    transaction_id INT NOT NULL,
    card_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    item_value NUMERIC(10,2) CHECK (item_value IS NULL OR item_value >= 0),
    CONSTRAINT fk_transactionitem_transaction
        FOREIGN KEY (transaction_id)
        REFERENCES transactions(transaction_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_transactionitem_card
        FOREIGN KEY (card_id)
        REFERENCES card(card_id)
        ON DELETE RESTRICT
);

CREATE INDEX idx_card_name ON card(card_name);
CREATE INDEX idx_card_set_id ON card(set_id);
CREATE INDEX idx_collection_user_id ON collection(user_id);
CREATE INDEX idx_collection_item_collection_id ON collection_item(collection_id);
CREATE INDEX idx_collection_item_card_id ON collection_item(card_id);
CREATE INDEX idx_price_history_card_captured
    ON price_history(card_id, captured_at DESC);
CREATE INDEX idx_transactions_user_date
    ON transactions(user_id, transaction_date);
CREATE INDEX idx_transaction_item_transaction_id
    ON transaction_item(transaction_id);
CREATE INDEX idx_transaction_item_card_id
    ON transaction_item(card_id);