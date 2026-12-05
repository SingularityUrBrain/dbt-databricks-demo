{% set old_etl_relation = ref('customer_orders_legacy') %}
{% set dbt_relation = ref('fct_customer_orders') %}

select distinct
    dbt_audit_row_status,
    dbt_audit_num_rows_in_status
from (
    {{ audit_helper.compare_and_classify_relation_rows(
        a_relation = ref('customer_orders_legacy'),
        b_relation = ref('fct_customer_orders'),
        primary_key_columns = ['order_id']
    ) }}
)