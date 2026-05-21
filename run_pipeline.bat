@echo off
echo Running Quantivora Pipeline - %date% %time%

call G:\Edu\Anaconda\Installed\Scripts\activate.bat
cd "G:\DATA ANALYTICS PROJECTS\Project-9 [Quantivora]\1_data_pipeline"

jupyter nbconvert --to notebook --execute 1_2__fetch_stocks.ipynb >> "G:\DATA ANALYTICS PROJECTS\Project-9 [Quantivora]\pipeline_log.txt" 2>&1
jupyter nbconvert --to notebook --execute 1_3__fetch_news.ipynb >> "G:\DATA ANALYTICS PROJECTS\Project-9 [Quantivora]\pipeline_log.txt" 2>&1
jupyter nbconvert --to notebook --execute 1_4__scrape_news.ipynb >> "G:\DATA ANALYTICS PROJECTS\Project-9 [Quantivora]\pipeline_log.txt" 2>&1
jupyter nbconvert --to notebook --execute 1_5__sentiment_scoring.ipynb >> "G:\DATA ANALYTICS PROJECTS\Project-9 [Quantivora]\pipeline_log.txt" 2>&1

echo Pipeline complete - %date% %time% >> "G:\DATA ANALYTICS PROJECTS\Project-9 [Quantivora]\pipeline_log.txt"
echo Pipeline complete - %date% %time%