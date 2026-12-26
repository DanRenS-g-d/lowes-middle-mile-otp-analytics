CREATE OR REPLACE VIEW vw_lowes_shipment_kpis AS
 SELECT shipment_id,
    upper(TRIM(BOTH FROM sub_account)) AS sub_account,
    TRIM(BOTH FROM carrier_name) AS carrier_name,
    TRIM(BOTH FROM origin_dc) AS origin_dc,
    upper(TRIM(BOTH FROM dest_store_state)) AS dest_store_state,
    tracking_status,
    dispatch_ts,
    scheduled_delivery_ts,
    actual_delivery_ts,
    COALESCE(NULLIF(TRIM(BOTH FROM delay_reason), ''::text), 'None'::text) AS delay_reason,
    round(EXTRACT(epoch FROM actual_delivery_ts - scheduled_delivery_ts) / 3600.0, 2) AS variance_hours,
        CASE
            WHEN actual_delivery_ts IS NULL THEN NULL::integer
            WHEN actual_delivery_ts <= scheduled_delivery_ts THEN 1
            ELSE 0
        END AS is_on_time,
    freight_cost_usd,
    miles,
        CASE
            WHEN miles > 0 THEN round(freight_cost_usd / miles::numeric, 2)
            ELSE NULL::numeric
        END AS cost_per_mile
   FROM stg_shipments;;
