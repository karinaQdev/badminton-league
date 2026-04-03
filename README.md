# Badminton League Management System

A simple backend-focused Rails application to manage badminton tournaments, players, matches, and leaderboards.

---

## Tech Stack

- Ruby 4.0.0
- Rails 8.1
- PostgreSQL
- Tailwind CSS

---

## Features

- **Players**: Create and delete players, and track their wins and losses.
- **Tournaments**: Manage tournaments and determine winners automatically.
- **Matches**: Record match results within tournaments with winner/loser validation.
- **Leaderboard**: Global ranking based on player performance (wins and losses).

---

## Models

- **Player**: name
- **Tournament**: name, has_many :matches
- **Match**: winner_id, loser_id, tournament_id

---

## Setup Instructions

```bash
git clone <repo_url>
cd badminton_league
bundle install
rails db:create
rails db:migrate
rails s
```