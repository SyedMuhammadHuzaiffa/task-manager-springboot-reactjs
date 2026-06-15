ALTER TABLE task
    ALTER COLUMN status TYPE VARCHAR(50)
        USING status::text,
    ALTER COLUMN priority TYPE VARCHAR(50)
        USING priority::text;
