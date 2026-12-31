SELECT 
    invoice_id,
    waybill_id,
    destination,
    GREATEST(weight_kg, volumetric_weight) AS chargeable_kg,
    invoiced_amount,
    expected_invoice,
    pad_discrepancy,
    claimable_overcharge,
    (pad_discrepancy + claimable_overcharge) AS total_dispute_zar
FROM shipments
WHERE pad_discrepancy > 0 OR claimable_overcharge > 0
ORDER BY total_dispute_zar DESC;

SELECT 
    invoice_id,
    waybill_id,
    destination,
    base_freight_cost,
    fuel_surcharge,
    ROUND((fuel_surcharge / NULLIF(base_freight_cost, 0)) * 100, 1) AS actual_fuel_pct,
    weight_kg,
    volumetric_weight,
    CASE 
        WHEN volumetric_weight > weight_kg THEN 'Volumetric Billed'
        ELSE 'Actual Weight Billed'
    END AS billing_weight_basis
FROM shipments
WHERE ROUND((fuel_surcharge / NULLIF(base_freight_cost, 0)) * 100, 1) <> 15.0
   OR volumetric_weight > weight_kg
ORDER BY actual_fuel_pct DESC;

