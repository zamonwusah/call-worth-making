# Is this call worth making?
A behavioural lead-ranking model for sales teams.

## Problem
Reps have limited calls. Which leads go first, and what happens as we keep calling?

## Data
Moro, Cortez & Rita, *Bank Marketing* (bank-additional-full), UCI Machine Learning Repository, CC BY 4.0.
41,188 telemarketing records from a Portuguese bank. CSV copy from github.com/selva86/datasets.

## Method
Logistic regression on contact behaviour and history. Trained on the earliest 80% of calls, tested on the latest 20%.
Call duration is excluded (leakage), as are age, job and marital status.

## Results (test set)
| Measure | Value |
|---|---|
| AUC, model | 0.687 |
| AUC, previous buyers first (baseline) | 0.631 |
| Yes rate, all leads | 30.8% |
| Yes rate, top 20% by score | 58.7% (1.9x) |
| Share of sales found in top 20% | 38% |

![Calls made](outputs/attempts.png)

Across all records, the yes rate is 13.0% for people called once and 4.1% for people called 8 or more times.

## Limits
- This does not show that extra calls cause refusals: people who say yes stop being called, and the call count is a final total.
- The yes rate rose from 6.4% in training to 30.8% in testing, so use scores to rank, not as probabilities.
- Portuguese banking data. A Nigerian team must retrain on its own records.

## Run
    pip install -r requirements.txt
    python train.py
    streamlit run app.py

Independent project