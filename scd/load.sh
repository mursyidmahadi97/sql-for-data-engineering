set -e
day=$1
py make_customers.py "$day"
psql -q -c "\copy stg_customers FROM data/customers_$day.csv CSV HEADER"
psql -q -v day="$day" -f scd/apply.sql