flowchart TB

    U["USERS<br/>----------------<br/>PK: user_id<br/>full_name<br/>city<br/>signup_date"]

    M["MERCHANTS<br/>----------------<br/>PK: merchant_id<br/>merchant_name<br/>category<br/>city"]

    C["CAMPAIGNS<br/>----------------<br/>PK: campaign_id<br/>campaign_name<br/>start_date<br/>end_date"]

    T["TRANSACTIONS<br/>----------------<br/>PK: txn_id<br/>FK: user_id<br/>FK: merchant_id<br/>FK: campaign_id<br/>amount<br/>status"]

    R["REFUNDS<br/>----------------<br/>PK: refund_id<br/>FK: txn_id<br/>refund_amount<br/>reason"]

    U -->|user_id| T
    M -->|merchant_id| T
    C -->|campaign_id| T
    T -->|txn_id| R
