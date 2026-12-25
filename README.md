# 100 Snowflake queries for everyday questions

Each query answers one question about your Snowflake account: who can read what, what ran, what failed, what it used. They only read; nothing is changed.

**[Open the page with all queries](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html)**: what each one does, how to read the result, which right it needs, and the SQL to copy.

**[Try the Snowflake audit demo](https://crosshire.ch/demo/snowflake/)** in your browser, with invented data. To run the audit app on your own machine and account, [send an enquiry](https://crosshire.ch/enquiry).

## People and sign-ins

| Question | SQL |
|---|---|
| [From which addresses and tools do people sign in, and how often does it fail?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#sign_ins_by_address) | [sign_ins_by_address.sql](queries/people/sign_ins_by_address.sql) |
| [How often did each user sign in, and how?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#user_sign_ins) | [user_sign_ins.sql](queries/people/user_sign_ins.sql) |
| [Which users have not signed in for 90 days?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#stale_users) | [stale_users.sql](queries/people/stale_users.sql) |
| [Who can sign in with only a password?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#users_without_mfa) | [users_without_mfa.sql](queries/people/users_without_mfa.sql) |
| [Who holds an admin role?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#admin_role_holders) | [admin_role_holders.sql](queries/people/admin_role_holders.sql) |
| [Which disabled users still hold roles?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#disabled_users_roles) | [disabled_users_roles.sql](queries/people/disabled_users_roles.sql) |
| [In which ways can each user sign in?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#user_sign_in_setup) | [user_sign_in_setup.sql](queries/people/user_sign_in_setup.sql) |
| [Which service users sign in with a password?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#password_service_users) | [password_service_users.sql](queries/people/password_service_users.sql) |
| [How old are the keys and access tokens?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#keys_and_tokens) | [keys_and_tokens.sql](queries/people/keys_and_tokens.sql) |
| [What does the Snowflake Trust Center report?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#trust_center_findings) | [trust_center_findings.sql](queries/people/trust_center_findings.sql) |
| [How are the security settings of the account set?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#account_security_settings) | [account_security_settings.sql](queries/people/account_security_settings.sql) |

## Rights and shares

| Question | SQL |
|---|---|
| [Which roles have a direct right on this table?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#rights_on_table) | [rights_on_table.sql](queries/rights/rights_on_table.sql) |
| [Which users can read this table, through all roles?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#who_can_read_table) | [who_can_read_table.sql](queries/rights/who_can_read_table.sql) |
| [How many rights does each role have, by kind?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#grants_by_role) | [grants_by_role.sql](queries/rights/grants_by_role.sql) |
| [What can every user do through the role PUBLIC?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#public_role_grants) | [public_role_grants.sql](queries/rights/public_role_grants.sql) |
| [Which rights will new tables get by themselves?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#future_grants) | [future_grants.sql](queries/rights/future_grants.sql) |
| [Which rights on tables and views were given or taken away lately?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#rights_log) | [rights_log.sql](queries/rights/rights_log.sql) |
| [With whom is each Streamlit app shared?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#streamlit_shares) | [streamlit_shares.sql](queries/rights/streamlit_shares.sql) |
| [Which shares leave this account, and to whom?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#shares_out) | [shares_out.sql](queries/rights/shares_out.sql) |
| [Which outside account reads which share?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#share_readers) | [share_readers.sql](queries/rights/share_readers.sql) |
| [Which integrations exist, and which roles may use them?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#integrations) | [integrations.sql](queries/rights/integrations.sql) |
| [Which secrets exist, who owns them and how old are they?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#secrets) | [secrets.sql](queries/rights/secrets.sql) |
| [Who changed users, roles or security settings?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#security_changes) | [security_changes.sql](queries/rights/security_changes.sql) |
| [Which role owns how many objects?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#owners) | [owners.sql](queries/rights/owners.sql) |

## Data protection and tags

| Question | SQL |
|---|---|
| [Which tags are in use, and how often?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#tags) | [tags.sql](queries/protection/tags.sql) |
| [Which databases, tables and columns carry each tag?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#tag_objects) | [tag_objects.sql](queries/protection/tag_objects.sql) |
| [Which columns hold personal data?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#columns_with_personal_data) | [columns_with_personal_data.sql](queries/protection/columns_with_personal_data.sql) |
| [Which columns have a mask?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#column_masks) | [column_masks.sql](queries/protection/column_masks.sql) |
| [Which tables have a row filter?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#row_filters) | [row_filters.sql](queries/protection/row_filters.sql) |
| [Which masking policies exist, and where are they attached?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#masking_policies) | [masking_policies.sql](queries/protection/masking_policies.sql) |
| [How many tables carry a policy, by kind?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#policies_by_kind) | [policies_by_kind.sql](queries/protection/policies_by_kind.sql) |
| [When was each table last checked for personal data?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#last_classification) | [last_classification.sql](queries/protection/last_classification.sql) |
| [Which data quality rules exist, and do they run?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#data_quality_rule_results) | [data_quality_rule_results.sql](queries/protection/data_quality_rule_results.sql) |
| [Who took files out: downloads from stages and unloads?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#file_downloads) | [file_downloads.sql](queries/protection/file_downloads.sql) |

## What exists

| Question | SQL |
|---|---|
| [How many databases, tables, views and users are there?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#object_counts) | [object_counts.sql](queries/objects/object_counts.sql) |
| [How many tables of each type are in each database?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#tables_by_type) | [tables_by_type.sql](queries/objects/tables_by_type.sql) |
| [Which views exist?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#views) | [views.sql](queries/objects/views.sql) |
| [Which columns does each table have?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#column_list) | [column_list.sql](queries/objects/column_list.sql) |
| [Who created, changed or dropped a table, and when?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#table_changes) | [table_changes.sql](queries/objects/table_changes.sql) |
| [Which view is built on which table?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#view_sources) | [view_sources.sql](queries/objects/view_sources.sql) |
| [Who reads each column, and when last?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#column_readers) | [column_readers.sql](queries/objects/column_readers.sql) |
| [Which tables are read most, and by how many users?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#most_read_tables) | [most_read_tables.sql](queries/objects/most_read_tables.sql) |
| [Which Iceberg tables exist, and how big are they?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#iceberg) | [iceberg.sql](queries/objects/iceberg.sql) |
| [On which tables is Search Optimization on?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#search_optimization) | [search_optimization.sql](queries/objects/search_optimization.sql) |
| [Who used each Streamlit app, and when?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#streamlit_access) | [streamlit_access.sql](queries/objects/streamlit_access.sql) |
| [Which Snowflake behaviour changes are on or off here?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#behavior_change_bundles) | [behavior_change_bundles.sql](queries/objects/behavior_change_bundles.sql) |
| [Which accounts does the organisation have?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#accounts) | [accounts.sql](queries/objects/accounts.sql) |
| [How fresh are the Snowflake usage views?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#data_freshness) | [data_freshness.sql](queries/objects/data_freshness.sql) |
| [Which databases come from another account?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#inbound_databases) | [inbound_databases.sql](queries/objects/inbound_databases.sql) |

## Tables and storage

| Question | SQL |
|---|---|
| [How does storage grow day by day?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#storage_by_day) | [storage_by_day.sql](queries/storage/storage_by_day.sql) |
| [How big is each table, with its history?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#table_storage) | [table_storage.sql](queries/storage/table_storage.sql) |
| [How big is each database, on average per day?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#database_storage) | [database_storage.sql](queries/storage/database_storage.sql) |
| [How many rows come and go per table and month?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#table_rows_monthly) | [table_rows_monthly.sql](queries/storage/table_rows_monthly.sql) |
| [Which tables are rewritten most?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#tables_rewritten_most) | [tables_rewritten_most.sql](queries/storage/tables_rewritten_most.sql) |
| [How much space do files in stages take?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#stage_storage) | [stage_storage.sql](queries/storage/stage_storage.sql) |
| [Which tables have not changed for the longest time?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#oldest_untouched_tables) | [oldest_untouched_tables.sql](queries/storage/oldest_untouched_tables.sql) |
| [Which backups exist, and how big are they?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#backups) | [backups.sql](queries/storage/backups.sql) |

## Queries

| Question | SQL |
|---|---|
| [What ran in the last hour, and did it work?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#queries_last_hour) | [queries_last_hour.sql](queries/queries/queries_last_hour.sql) |
| [How many queries failed each day?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#failed_queries_by_day) | [failed_queries_by_day.sql](queries/queries/failed_queries_by_day.sql) |
| [Which errors come up most?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#failed_queries) | [failed_queries.sql](queries/queries/failed_queries.sql) |
| [Which queries run longest?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#longest_queries) | [longest_queries.sql](queries/queries/longest_queries.sql) |
| [Which queries send very large results to a tool?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#large_result_sets) | [large_result_sets.sql](queries/queries/large_result_sets.sql) |
| [Which tools send queries?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#queries_by_tool) | [queries_by_tool.sql](queries/queries/queries_by_tool.sql) |
| [At which hours is the account busy?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#queries_by_hour) | [queries_by_hour.sql](queries/queries/queries_by_hour.sql) |
| [When do queries wait for a free slot?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#queuing_overload) | [queuing_overload.sql](queries/queries/queuing_overload.sql) |
| [Which queries run out of memory?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#spilling_queries) | [spilling_queries.sql](queries/queries/spilling_queries.sql) |
| [Which tables are read almost in full?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#table_pruning_gap) | [table_pruning_gap.sql](queries/queries/table_pruning_gap.sql) |
| [Which queries run again and again?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#repeated_query_shapes) | [repeated_query_shapes.sql](queries/queries/repeated_query_shapes.sql) |
| [What does Snowflake itself say about slow queries?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#query_insights) | [query_insights.sql](queries/queries/query_insights.sql) |
| [Which step of this one query took the time?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#query_steps) | [query_steps.sql](queries/queries/query_steps.sql) |
| [Is there a time limit for queries?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#query_time_limit) | [query_time_limit.sql](queries/queries/query_time_limit.sql) |

## Warehouses and clusters

| Question | SQL |
|---|---|
| [Which warehouses exist, and how are they set?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#warehouses) | [warehouses.sql](queries/compute/warehouses.sql) |
| [How busy is this warehouse right now?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#warehouse_load_now) | [warehouse_load_now.sql](queries/compute/warehouse_load_now.sql) |
| [When did each warehouse start and stop?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#warehouse_starts_and_stops) | [warehouse_starts_and_stops.sql](queries/compute/warehouse_starts_and_stops.sql) |
| [Who starts each warehouse?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#warehouse_started_by) | [warehouse_started_by.sql](queries/compute/warehouse_started_by.sql) |

## Loads, jobs and pipelines

| Question | SQL |
|---|---|
| [Who writes to each table, and when last?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#table_writers) | [table_writers.sql](queries/pipelines/table_writers.sql) |
| [Which loads failed or lost rows?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#load_results) | [load_results.sql](queries/pipelines/load_results.sql) |
| [Which loads bring many tiny files?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#loaded_file_sizes) | [loaded_file_sizes.sql](queries/pipelines/loaded_file_sizes.sql) |
| [How long do files wait before Snowpipe loads them?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#snowpipe_latency) | [snowpipe_latency.sql](queries/pipelines/snowpipe_latency.sql) |
| [When did each pipe last load a file?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#pipes_last_file) | [pipes_last_file.sql](queries/pipelines/pipes_last_file.sql) |
| [How many task runs were good, failed or skipped each day?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#task_runs_by_day) | [task_runs_by_day.sql](queries/pipelines/task_runs_by_day.sql) |
| [Which tasks fail?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#task_failures) | [task_failures.sql](queries/pipelines/task_failures.sql) |
| [Which tasks are paused or no longer run?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#tasks) | [tasks.sql](queries/pipelines/tasks.sql) |
| [Which tasks have lost their owner role?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#tasks_without_owner) | [tasks_without_owner.sql](queries/pipelines/tasks_without_owner.sql) |
| [How did the dbt project runs inside Snowflake end?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#dbt_project_runs) | [dbt_project_runs.sql](queries/pipelines/dbt_project_runs.sql) |
| [How did the task runs of the last 24 hours end?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#task_runs_last_day) | [task_runs_last_day.sql](queries/pipelines/task_runs_last_day.sql) |
| [Which alerts fired or failed?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#alerts) | [alerts.sql](queries/pipelines/alerts.sql) |
| [How often did each dynamic table refresh, and did it work?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#dynamic_table_refreshes) | [dynamic_table_refreshes.sql](queries/pipelines/dynamic_table_refreshes.sql) |
| [Which streams are out of date?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#streams) | [streams.sql](queries/pipelines/streams.sql) |

## AI and services

| Question | SQL |
|---|---|
| [Who uses Cortex Analyst, and how much?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#cortex_analyst) | [cortex_analyst.sql](queries/ai/cortex_analyst.sql) |
| [Which AI functions are used, by whom?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#ai_functions_by_user) | [ai_functions_by_user.sql](queries/ai/ai_functions_by_user.sql) |
| [Which Cortex agents are used, and by whom?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#cortex_agents) | [cortex_agents.sql](queries/ai/cortex_agents.sql) |
| [Which container services are running?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#container_services) | [container_services.sql](queries/ai/container_services.sql) |

## Cost

| Question | SQL |
|---|---|
| [How many credits did each warehouse use per day?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#credits_by_warehouse) | [credits_by_warehouse.sql](queries/cost/credits_by_warehouse.sql) |
| [How do the credits split over the services?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#credits_by_service) | [credits_by_service.sql](queries/cost/credits_by_service.sql) |
| [How many credits do the serverless services use per day?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#serverless_credits) | [serverless_credits.sql](queries/cost/serverless_credits.sql) |
| [How many credits did each user's queries use?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#credits_by_user) | [credits_by_user.sql](queries/cost/credits_by_user.sql) |
| [What did each day cost in money?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#cost_by_day) | [cost_by_day.sql](queries/cost/cost_by_day.sql) |
| [Which prices do we pay?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#prices) | [prices.sql](queries/cost/prices.sql) |
| [Which tables keep more history than live data?](https://darshanmeel.github.io/crosshire-audit-snowflake-admin/readme.html#history_larger_than_data) | [history_larger_than_data.sql](queries/cost/history_larger_than_data.sql) |

## Good to know

- Names such as `my_table` are yours to fill in.
- Tested with invented data. 3 commands could not be tested that way; the page marks them.
- Made by [Crosshire](https://crosshire.ch). The Crosshire audit app for Snowflake goes further: it finds waste and risks and says what to change.

## Licence

[MIT](LICENSE-MIT.md) or [Apache 2.0](LICENSE-APACHE.md), as you like.
