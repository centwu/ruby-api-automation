# Faker API Automation (Ruby + RSpec)

This project is an **API automation test framework** built using **Ruby**, **RSpec**, and **HTTParty** to validate the Faker API (`https://fakerapi.it`).  
It covers multiple resources such as **Companies, Users, and Products**, including support for optional query parameters and deterministic testing using seeds.

---

## 📌 Tech Stack & Tools

### Required
- **Ruby** ≥ 3.0
- **Bundler**  
- **RSpec**  
- **HTTParty**  
- **dotenv**  

---

## 📂 Project Structure

```
spec/
 ├── helpers/
 ├── models/
 ├── services/
 ├── specs/
 └── spec_helper.rb
.env
Gemfile
README.md
```

---

## ⚙️ Environment Setup

### 1. RVM (Ruby Version Manager)
This project uses **RVM** for Ruby version management to ensure environment consistency.

Install RVM:
```bash
\curl -sSL https://get.rvm.io | bash -s stable --ruby
```

Restart your terminal, then verify:
```bash
rvm --version
```

The project is tested with:

- **Ruby 3.2.2**

Install and use it with RVM:
```bash
rvm install 3.3.8
rvm use 3.3.8 --default
```

### 2. Install Dependencies

```bash
gem install bundler
bundle install
```

---

### 2️⃣ Environment Variables

Create a `.env` by copying `.env.example` file

---

## Running the Tests

Run all tests:
```bash
bundle exec rspec
```

Run a specific spec:
```bash
bundle exec rspec spec/specs/companies_spec.rb
```