# Диаграмма схемы БД интернет-магазина

```
┌─────────────────┐
│   categories    │
├─────────────────┤
│ id (PK)         │
│ name            │
│ parent_id (FK)  │ ───┐
│ created_at      │    │
│ updated_at      │    │
└─────────────────┘    │
         │              │
         │              │
         ▼              │
┌─────────────────┐     │
│    products     │     │
├─────────────────┤     │
│ id (PK)         │     │
│ name            │     │
│ quantity        │     │
│ price           │     │
│ category_id (FK)│ ────┘
│ created_at      │
│ updated_at      │
└─────────────────┘
         │
         │
         ▼
┌─────────────────┐
│   order_items   │
├─────────────────┤
│ id (PK)         │
│ order_id (FK)   │ ───┐
│ product_id (FK) │ ───┼──┐
│ quantity        │    │  │
│ unit_price      │    │  │
│ total_price     │    │  │
│ created_at      │    │  │
└─────────────────┘    │  │
         │              │  │
         │              │  │
         ▼              │  │
┌─────────────────┐     │  │
│     orders      │     │  │
├─────────────────┤     │  │
│ id (PK)         │ ◄───┘  │
│ client_id (FK)  │ ───┐   │
│ order_date      │    │   │
│ status          │    │   │
│ total_amount    │    │   │
│ created_at      │    │   │
│ updated_at      │    │   │
└─────────────────┘    │   │
         │              │   │
         │              │   │
         ▼              │   │
┌─────────────────┐     │   │
│     clients     │ ◄───┘   │
├─────────────────┤         │
│ id (PK)         │         │
│ name            │         │
│ address         │         │
│ created_at      │         │
│ updated_at      │         │
└─────────────────┘         │
                             │
                             │
                             ▼
                    ┌─────────────────┐
                    │    products     │
                    │ (уже показана)  │
                    └─────────────────┘
