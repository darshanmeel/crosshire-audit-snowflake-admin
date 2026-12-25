-- Which step of this one query took the time?
-- Shows the steps of one query and which of them took the time. Run it right after your query, or put in its id.
-- Needs: OPERATE or MONITOR on the warehouse, or your own query

SELECT step_id, operator_id, operator_type,
       operator_statistics:input_rows::NUMBER AS rows_in,
       operator_statistics:output_rows::NUMBER AS rows_out,
       ROUND(100 * execution_time_breakdown:overall_percentage::FLOAT, 1) AS percent_of_time
FROM TABLE(GET_QUERY_OPERATOR_STATS(LAST_QUERY_ID()))
ORDER BY percent_of_time DESC NULLS LAST;
