Goal: POST /orders/{id}/cancel refuses orders older than 24 hours.
Context: cancel_order() in app/db.py, route in app/routes/orders.py,
  errors via APIError in app/errors.py. created_at is an ISO string.
Rules: same error style as the existing cancel errors.
  Do not edit existing tests.
Done when:
  - an order created 25 h ago -> 409 {"error": "order_too_old"}
  - an order created 23 h ago -> 200, status "cancelled"
  - make test and make lint pass
