# Music Recommendation System (R Shiny)

Interactive R Shiny music recommendation system built as part of a Statistical Analysis course.
This project explores similarity and preference signals in music data, and serves recommendations through a Shiny UI.

## Goal

* Model user/music similarity relationships
* Estimate which songs are “closest” to a selected track
* Provide a simple recommender experience directly in-browser through Shiny

## Methods

* **Language:** R
* **Interactive:** Shiny app UI
* **Recommendation approaches:**
  * Item-Based Collaborative Filtering
  * Association Rules Mining
* **Core tasks:** preprocessing, feature engineering, similarity computation, exploratory statistical analysis
* Deliverables include both notebook-based analysis (RMarkdown) and the interactive app

## Repo Structure

```
.
├─ notebooks/          # source exploratory + modeling work (Rmd)
├─ app/                # Shiny code (app.R / data files)
└─ reports/            # final PDF
```

## Deliverables

* Notebook / source analysis → `notebooks/`
* Final report → `reports/`
* Shiny runnable app → `app/`

## Live App

A deployed Shiny version is available here:
[https://amanda-magzal.shinyapps.io/recsys/](https://amanda-magzal.shinyapps.io/recsys/)

## Result Summary

Final recommendations are generated using item-based collaborative filtering and association rules, surfaced interactively through Shiny. This project demonstrates how statistical analysis + lightweight similarity modeling can generate meaningful music recommendations and surface musically related titles inside a simple production-like interactive UI.
