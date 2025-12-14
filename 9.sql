SELECT
    SPLIT_PART(address, ' ', ARRAY_LENGTH(STRING_TO_ARRAY(address, ' '), 1)) AS street_type,
    COUNT(*) AS address_count
FROM address
GROUP BY street_type
ORDER BY address_count DESC;
