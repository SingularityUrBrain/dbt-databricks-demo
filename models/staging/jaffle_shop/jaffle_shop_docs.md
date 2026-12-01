{% docs order_status %}

Fulfillment lifecycle for a Jaffle Shop order. Stored as snake_case
string values in the source:

| status         | definition                                       |
|----------------|--------------------------------------------------|
| placed         | Order placed, not yet shipped                    |
| shipped        | Order has been shipped, not yet been delivered   |
| completed      | Order has been received by the customer          |
| return_pending | Customer indicated they want to return this item |
| returned       | Item has been returned                           |

{% enddocs %}