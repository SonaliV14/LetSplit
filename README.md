**LetSplit 💸**

LetSplit is a backend-focused expense sharing application, inspired by Splitwise. It is designed to demonstrate object-oriented design, clean architecture, and balanced simplification logic.


**The repository includes:**

Functional requirements

Database schema (SQL)

Backend implementation (Java)

API definitions (JavaScript)

UML class diagram (JPEG Image)


**Features**

- Create and manage user groups
- Add shared expenses
- Support multiple split strategies
   1)Equal split
   2) Exact amount split
   3) Percentage split
- Track balances (who owes whom)
- Simplify debts to minimize transactions
- Settle payments between users
- System Design Overview

The application follows object-oriented principles and uses design patterns to ensure extensibility and maintainability.


**Key Design Patterns Used**

Strategy Pattern – for handling different split types (Equal, Exact, Percentage)

Factory Pattern – for selecting split strategy at runtime

Observer Pattern – to notify users when balances change

Model-Driven Design – clean separation between entities and business logic


**UML Class Diagram**

The UML diagram defines the core entities and relationships:

1) User – represents an individual user and tracks balances
2) Group – manages members, expenses, and settlements
3) Expense – represents a shared expense
4) Split & SplitStrategy – encapsulates split logic
5) DebtSimplifier – simplifies balances

*Refer to the attached UML diagram in the repository for full class relationships.


**Core Components**

1) User

- Maintains user details
- Tracks balance with other users
- Observes group updates

2️) Group

- Holds members and expenses
- Updates balances
- Handles settlements
- Simplifies debts

3️) Expense

- Stores expense metadata
- Supports multiple split strategies

4️) Split Strategies

- EqualSplit
- ExactSplit
- PercentageSplit

5️) Debt Simplifier

- Reduces multiple transactions
- Computes net balances efficiently


**Database Schema**

The SQL file defines tables for:

1) Users
2) Groups
3) Group Members
4) Expenses
5) Splits
6) Balances

The schema is designed to:

- Maintain referential integrity
- Support multiple split types
- Enable efficient balance queries

*See the .sql file in the repository for the complete schema.


**API Endpoints**

The JavaScript file documents REST-style endpoints such as:

- Create user
- Create group
- Add expense
- Get balances
- Settle payment

These endpoints serve as a contract between frontend and backend layers.


**This project focuses primarily on design and backend logic, not deployment.**


**Repository Context**

This project was built as part of an Engineering Design Assignment with the goal of evaluating:

- System design thinking
- Code structure and clarity
- Extensibility and correctness
- Ability to explain architectural decisions


**Author**

Sonali

⭐ If you find this project useful or well-designed, feel free to star the repository!
