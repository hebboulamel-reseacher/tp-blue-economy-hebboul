%%writefile scripts/merge_stations.sh
#!/bin/bash
# Count and merge the SST station files (TP1)
set -e
for f in data/raw/station_*.csv; do
  echo "$f: $(tail -n +2 "$f" | wc -l) measurements"
done
head -n 1 data/raw/station_01.csv > data/processed/all_stations.csv
tail -q -n +2 data/raw/station_*.csv >> data/processed/all_stations.csv
echo "Merged: $(tail -n +2 data/processed/all_stations.csv | wc -l) rows"
