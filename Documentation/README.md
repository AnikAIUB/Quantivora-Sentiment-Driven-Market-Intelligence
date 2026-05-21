# 📊 Quantivora — Sentiment-Driven Market Intelligence

> An end-to-end data analytics project that investigates whether financial news sentiment can predict next-day stock returns for 8 major US-listed equities.

---

## 🧭 Project Overview

**Quantivora** is a full-lifecycle analytics pipeline that collects financial news and stock price data daily, scores articles for sentiment, runs statistical analyses, and visualises findings in an interactive Power BI dashboard.

**Research question:** *Does financial news sentiment have a measurable effect on next-day stock returns?*

**Tickers tracked:** `AAPL` · `TSLA` · `MSFT` · `AMZN` · `NVDA` · `META` · `GOOGL` · `AMD`

---

## 🗂️ Project Structure

```
Project-9 [Quantivora]/
├── data_pipeline/
│   ├── 01_db_connection.ipynb       — Connect to SQL Server & verify schema
│   ├── 02_fetch_stocks.ipynb        — Pull OHLCV data via Alpha Vantage API
│   ├── 03_fetch_news.ipynb          — Fetch news articles via NewsAPI
│   ├── 04_scrape_news.ipynb         — Scrape Yahoo Finance via Selenium + BS4
│   └── 05_sentiment_scoring.ipynb   — Score articles with VADER + custom lexicon
│
├── analysis/
│   ├── 06_eda.ipynb                 — Exploratory data analysis & distributions
│   ├── 07_correlation_analysis.ipynb — Pearson correlation, lag analysis
│   ├── 08_hypothesis_testing.ipynb  — T-tests, A/B testing, Cohen's d
│   └── 09_time_series.ipynb         — Rolling volatility, moving averages
│
├── dashboard/
│   └── quantivora_dashboard.pbix    — 5-page interactive Power BI dashboard
│
├── sql/
│   ├── schema.sql                   — 6-table SQL Server schema
│   └── queries.sql                  — Analysis & reporting queries
│
└── exports/
    ├── *.csv                        — Exported analysis datasets
    └── *.png                        — Chart images for reporting
```

---

## 🛠️ Tech Stack

| Layer | Tools |
|---|---|
| **Language** | Python 3.12 (Anaconda) |
| **Notebook Environment** | Jupyter Notebook |
| **Database** | Microsoft SQL Server 2022 |
| **Dashboard** | Power BI (5 pages, 6 DAX measures) |
| **Data Collection** | Alpha Vantage API, NewsAPI, Selenium + BeautifulSoup |
| **Sentiment Analysis** | VADER + 48-term custom financial lexicon |
| **Statistical Analysis** | SciPy, Pandas, NumPy |
| **Visualisation** | Matplotlib, Seaborn, Plotly |
| **Automation** | Windows Task Scheduler + nbconvert |
| **Version Control** | Git & GitHub |

---

## 🗄️ Database Schema

SQL Server 2022 database with 6 tables:

| Table | Description |
|---|---|
| `watchlist` | Tracked tickers and metadata |
| `stock_prices` | Daily OHLCV price data |
| `news_articles` | Raw fetched & scraped articles |
| `sentiment_scores` | Per-article VADER sentiment scores |
| `daily_sentiment_summary` | Aggregated daily sentiment per ticker |
| `reddit_posts` | Reserved for future social data |

All insert functions include **two-layer duplicate protection** — Python pre-checks and SQL `UNIQUE` constraints.

---

## 📡 Data Pipeline

```
Alpha Vantage API  ──┐
NewsAPI            ──┼──► SQL Server ──► Sentiment Scoring ──► Analysis ──► Power BI
Yahoo Finance      ──┘
(Selenium + BS4)
```

The pipeline runs automatically every day via **Windows Task Scheduler**, which triggers `nbconvert` to execute the data pipeline notebooks headlessly.

---

## 🔬 Statistical Methods

- **Exploratory Data Analysis** — distributions, returns, sentiment score profiles
- **Pearson Correlation** — sentiment vs. next-day return, with lag analysis
- **T-Tests** — significance testing between high/low sentiment days
- **A/B Testing** — high vs. low sentiment performance with Cohen's d effect size
- **Rolling Volatility & Moving Averages** — time-series trend analysis

---

## 📈 Key Findings

| Metric | Finding |
|---|---|
| Best-performing ticker | **AMD** — highest returns, most positive sentiment, most volatile |
| Worst-performing ticker | **MSFT** — lowest returns, most negative sentiment |
| A/B test result | High-sentiment days outperform low-sentiment days by **+0.57%** |
| Overall conclusion | Results are currently **inconclusive** due to limited data volume |

> ⚠️ **Note:** The daily pipeline continues to run and accumulate data. Conclusions will be revisited as the dataset grows.

---

## ⚙️ Setup & Usage

### Prerequisites
- Python 3.12 via Anaconda
- Microsoft SQL Server 2022
- Power BI Desktop
- Chrome (for Selenium scraping)

### Required Python Packages
```
pandas numpy matplotlib seaborn plotly scipy
vaderSentiment sqlalchemy pyodbc
beautifulsoup4 selenium newsapi-python requests
```

### Configuration
1. Set your API keys in a `.env` file (not committed to repo):
   ```
   ALPHA_VANTAGE_KEY=your_key_here
   NEWS_API_KEY=your_key_here
   ```
2. Update the SQL Server connection string in `01_db_connection.ipynb` to match your server name.
3. Run notebooks in order: `01` → `05` for the pipeline, then `06` → `09` for analysis.

---

## 🤖 Automation

The daily pipeline is scheduled via **Windows Task Scheduler** using `nbconvert`:

```batch
jupyter nbconvert --to notebook --execute data_pipeline/02_fetch_stocks.ipynb
jupyter nbconvert --to notebook --execute data_pipeline/03_fetch_news.ipynb
jupyter nbconvert --to notebook --execute data_pipeline/04_scrape_news.ipynb
jupyter nbconvert --to notebook --execute data_pipeline/05_sentiment_scoring.ipynb
```

---

## 📊 Power BI Dashboard

The dashboard contains 5 pages:
1. **Overview** — high-level KPIs and ticker summary
2. **Sentiment Analysis** — sentiment trends over time per ticker
3. **Stock Performance** — price and returns visualisation
4. **Correlation Explorer** — sentiment vs. return scatter plots
5. **A/B Test Results** — high vs. low sentiment day comparison

---

## 📁 Key Design Decisions

- **SQLAlchemy** over raw `pyodbc` — eliminates driver warnings and improves query handling
- **NewsAPI + Yahoo Finance** instead of Reddit — Reddit API restrictions made PRAW unreliable for this use case
- **Custom VADER lexicon** — 48 financial terms (e.g. *bullish*, *dilution*, *rally*) added to improve domain accuracy
- **Selenium drivers are explicitly closed** after every scraping session to prevent resource leaks
- **Two-layer duplicate protection** on all write operations after a pipeline run produced duplicate rows

---

## 📄 License

This project was built for portfolio and educational purposes.
