CREATE TABLE user_access (
    user_id BIGINT NOT NULL REFERENCES app_user (id) ON DELETE CASCADE,
    access_id BIGINT NOT NULL REFERENCES access (id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, access_id)
);
