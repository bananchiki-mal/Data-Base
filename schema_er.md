# ER-диаграмма базы данных библиотеки

```mermaid
erDiagram
    author {
        bigint author_id PK
        text last_name
        text first_name
        text country
    }
    book {
        bigint book_id PK
        bigint author_id FK
        text title
        text isbn
        integer publish_year
        text genre
    }
    reader {
        bigint reader_id PK
        text last_name
        text first_name
        text email
        text phone
        date registered_at
    }
    loan {
        bigint loan_id PK
        bigint book_id FK
        bigint reader_id FK
        date loaned_at
        date due_date
        date returned_at
    }

    author ||--o{ book : "1:N (пишет)"
    book ||--o{ loan : "1:N (выдается)"
    reader ||--o{ loan : "1:N (берет)"
```
