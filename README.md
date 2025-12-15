User Communication System – SQL Database

This repository contains my university project for a **relational SQL database** that supports a basic **user-to-user communication system**.  
The database is designed to store user profiles, authentication data, relationships (friends/blocks), and communication logs between users.

---

## 🎯 Project Overview

The goal of this project is to model and implement the backend database for a platform where:

- Users can create profiles.
- Users can send messages to each other.
- Users can add others as friends.
- Users can block other users.
- All communications and relationship changes are stored and traceable.

This repository focuses on the **database layer only** (tables, relationships, constraints, and example queries).

---

## ✨ Main Features

- **User Management**
  - Stores user personal information (name, address, phone, etc.).
  - Stores login credentials (username and password – with recommendations to store passwords securely).

- **Communication Logs**
  - Stores all messages exchanged between users.
  - Logs timestamp, sender, receiver, and message content.

- **User Relationships**
  - Tracks **friendships** between users.
  - Tracks **block lists** (who blocked whom and when).
  - Stores actions like adding/removing friends and blocking/unblocking users.
