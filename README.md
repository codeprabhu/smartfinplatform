# Smart Finance Planner App

## Project Overview

The Smart Finance Planner App is a mobile application designed to help users manage multiple credit cards, track expenses, and make smarter payment decisions.

The primary goal of the application is to recommend the best credit card for a transaction based on available rewards, cashback offers, and spending categories.

The application will also provide features such as expense tracking, spending analytics, payment reminders, and personalized financial insights.

---

# Problem Statement

Users often own multiple credit cards but face difficulties in:

- Knowing which card provides the best cashback or rewards
- Remembering card-specific offers and benefits
- Tracking monthly expenses
- Managing due dates and payments
- Understanding spending habits

This application aims to solve these problems through a centralized finance management platform.

---

# Project Objectives

The application should allow users to:

- Add and manage multiple credit cards
- View card benefits and offers
- Get smart card recommendations during payments
- Track expenses and spending categories
- Analyze monthly spending patterns
- Receive payment reminders and insights

---

# Target Users

- Users with multiple credit cards
- Users who want to maximize cashback and rewards
- Users looking for better expense management
- Users interested in personal finance planning

---

# Core Features

---

## 1. User Authentication

### Features
- User registration
- User login
- Logout functionality
- Secure authentication using JWT

### Screens
- Splash Screen
- Login Screen
- Signup Screen

---

## 2. Credit Card Management

### Features
- Add multiple credit cards
- Edit card details
- Delete cards
- View saved cards

### Card Information
- Card Name
- Bank Name
- Card Type
- Cashback Percentage
- Reward Type
- Annual Fee
- Joining Fee
- Card Network
- Offer Categories

---

## 3. Smart Card Recommendation Engine

### Description
The application should recommend the best card for a transaction based on:

- Merchant
- Transaction amount
- Expense category
- Online/Offline payment mode
- Available cashback/rewards

### Example

#### Input
- Merchant: Amazon
- Amount: ₹5000
- Category: Shopping
- Mode: Online

#### Output
- Recommended Card
- Cashback Amount
- Reward Information
- Reason for Recommendation

---

## 4. Expense Tracker

### Features
- Add expenses
- Edit expenses
- Delete expenses
- Categorize expenses

### Categories
- Food
- Shopping
- Fuel
- Entertainment
- Travel
- Bills
- Healthcare
- Others

---

## 5. Analytics Dashboard

### Dashboard Information
- Total Monthly Spending
- Category-wise Spending
- Most Used Card
- Cashback Earned
- Spending Trends

### Visualizations
- Pie Charts
- Bar Graphs
- Monthly Reports

---

## 6. Payment & Due Date Reminder

### Features
- Credit card due reminders
- EMI reminders
- Bill payment alerts

---

## 7. Offers & Deals Section

### Features
- Display current card offers
- Shopping deals
- Dining offers
- Travel offers
- Cashback campaigns

---

## 8. Financial Insights

### Examples
- Spending pattern analysis
- Monthly spending comparison
- Savings suggestions
- Cashback optimization insights

---

# Stretch Features (Optional)

These features can be implemented if time permits.

- OCR-based card scanning
- SMS expense parsing
- AI-based financial assistant
- Dark mode
- Multi-language support
- Wallet health score
- Savings prediction
- Notification center

---

# Technology Stack

---

## Mobile Application
- Flutter
- Dart

---

## Backend
- Spring Boot
- Java

---

## Database
- PostgreSQL

---

## Authentication
- JWT Authentication

---

## API Testing
- Postman

---

## Version Control
- Git
- GitHub

---

## UI/UX Design
- Figma

---

# Suggested Architecture

```text
Mobile App (Flutter)
        |
REST APIs (Spring Boot)
        |
PostgreSQL Database
