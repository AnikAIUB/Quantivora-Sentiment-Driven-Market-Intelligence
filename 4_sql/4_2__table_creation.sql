USE Quantivora;


CREATE TABLE watchlist (
    ticker_id    INT IDENTITY(1,1) PRIMARY KEY,
    ticker       VARCHAR(10)  NOT NULL UNIQUE,
    company_name VARCHAR(100) NOT NULL,
    sector       VARCHAR(100) NULL,
    is_active    BIT          DEFAULT 1,
    added_at     DATETIME     DEFAULT GETDATE()
);
INSERT INTO watchlist (ticker, company_name, sector)
VALUES
    ('AAPL',  'Apple Inc.',              'Technology'),
    ('TSLA',  'Tesla Inc.',              'Automotive / EV'),
    ('MSFT',  'Microsoft Corporation',   'Technology'),
    ('AMZN',  'Amazon.com Inc.',         'E-Commerce'),
    ('NVDA',  'NVIDIA Corporation',      'Semiconductors'),
    ('META',  'Meta Platforms Inc.',     'Social Media'),
    ('GOOGL', 'Alphabet Inc.',           'Technology'),
    ('AMD',   'Advanced Micro Devices',  'Semiconductors');

SELECT * FROM watchlist;



CREATE TABLE stock_prices (
    price_id      INT IDENTITY(1,1) PRIMARY KEY,
    ticker        VARCHAR(10)   NOT NULL,
    price_date    DATE          NOT NULL,
    open_price    DECIMAL(10,4) NOT NULL,
    high_price    DECIMAL(10,4) NOT NULL,
    low_price     DECIMAL(10,4) NOT NULL,
    close_price   DECIMAL(10,4) NOT NULL,
    volume        BIGINT        NOT NULL,
    daily_return  DECIMAL(8,4)  NULL,
    created_at    DATETIME      DEFAULT GETDATE(),

    CONSTRAINT uq_ticker_date UNIQUE (ticker, price_date),
    CONSTRAINT fk_stock_ticker FOREIGN KEY (ticker) 
        REFERENCES watchlist(ticker)
);



CREATE TABLE reddit_posts (
    post_id          INT IDENTITY(1,1) PRIMARY KEY,
    reddit_post_id   VARCHAR(20)  NOT NULL UNIQUE,
    subreddit        VARCHAR(50)  NOT NULL,
    title            NVARCHAR(500) NOT NULL,
    body             NVARCHAR(MAX) NULL,
    author           VARCHAR(100) NULL,
    upvotes          INT          DEFAULT 0,
    num_comments     INT          DEFAULT 0,
    upvote_ratio     FLOAT        NULL,
    post_date        DATE         NOT NULL,
    post_datetime    DATETIME     NOT NULL,
    tickers_mentioned VARCHAR(200) NULL,
    created_at       DATETIME     DEFAULT GETDATE()
);



CREATE TABLE news_articles (
    article_id        INT IDENTITY(1,1) PRIMARY KEY,
    source            VARCHAR(100)  NOT NULL,
    headline          NVARCHAR(500) NOT NULL,
    summary           NVARCHAR(MAX) NULL,
    url               VARCHAR(1000) NULL,
    article_date      DATE          NOT NULL,
    tickers_mentioned VARCHAR(200)  NULL,
    created_at        DATETIME      DEFAULT GETDATE(),

    CONSTRAINT uq_headline_date UNIQUE (headline, article_date)
);



CREATE TABLE sentiment_scores (
    score_id        INT IDENTITY(1,1) PRIMARY KEY,
    source_type     VARCHAR(10)  NOT NULL,
    source_id       INT          NOT NULL,
    ticker          VARCHAR(10)  NOT NULL,
    score_date      DATE         NOT NULL,
    compound_score  FLOAT        NOT NULL,
    positive_score  FLOAT        NOT NULL,
    neutral_score   FLOAT        NOT NULL,
    negative_score  FLOAT        NOT NULL,
    created_at      DATETIME     DEFAULT GETDATE(),

    CONSTRAINT chk_source_type CHECK (source_type IN ('reddit', 'news')),
    CONSTRAINT fk_sentiment_ticker FOREIGN KEY (ticker)
        REFERENCES watchlist(ticker)
);



CREATE TABLE daily_sentiment_summary (
    summary_id           INT IDENTITY(1,1) PRIMARY KEY,
    ticker               VARCHAR(10)  NOT NULL,
    summary_date         DATE         NOT NULL,
    avg_compound         FLOAT        NULL,
    sentiment_label      VARCHAR(10)  NULL,
    reddit_post_count    INT          DEFAULT 0,
    news_article_count   INT          DEFAULT 0,
    total_upvotes        INT          DEFAULT 0,
    close_price          DECIMAL(10,4) NULL,
    daily_return         DECIMAL(8,4)  NULL,
    next_day_return      DECIMAL(8,4)  NULL,
    created_at           DATETIME     DEFAULT GETDATE(),

    CONSTRAINT uq_summary_ticker_date UNIQUE (ticker, summary_date),
    CONSTRAINT chk_sentiment_label CHECK (sentiment_label IN ('positive', 'neutral', 'negative')),
    CONSTRAINT fk_summary_ticker FOREIGN KEY (ticker)
        REFERENCES watchlist(ticker)
);




--entire schema
SELECT 
    t.name        AS table_name,
    c.name        AS column_name,
    tp.name       AS data_type,
    c.max_length,
    c.is_nullable
FROM sys.tables t
JOIN sys.columns c  ON t.object_id = c.object_id
JOIN sys.types tp   ON c.user_type_id = tp.user_type_id
ORDER BY t.name, c.column_id;


--table names and row counts:
SELECT 
    t.name                                    AS table_name,
    i.rows                                    AS row_count
FROM sys.tables t
JOIN sys.sysindexes i ON t.object_id = i.id
WHERE i.indid IN (0,1)
ORDER BY t.name;