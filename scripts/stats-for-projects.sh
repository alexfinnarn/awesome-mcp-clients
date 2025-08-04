#!/usr/bin/env bash
# Script to extract stats from project GitHub information.

# Create CSV header.
CSV_FILE="project_stats.csv"
echo "repo_link,total_issue_count,star_count" > "$CSV_FILE"

# Extract GitHub project links.
# Example format: `<tr><th align="left">GitHub</th><td>https://github.com/Xingsandesu/CarrotAI</td></tr>`
REPO_LINKS=$(grep -o '<th align="left">GitHub</th><td>https://github.com/[^<]*' README.md | sed 's/.*https:\/\/github\.com\///'  | grep '/' | tr '\n' ' ')

# Convert space-delimited string to array.
read -a repo_array <<< "$REPO_LINKS"

# Loop through repos and gather stats.
for owner_repo in "${repo_array[@]}"; do
    echo "Processing: $owner_repo"
    
    # Get star and issue counts.
    json_output=$(gh repo view "$owner_repo" --json stargazerCount,issues)
    star_count=$(echo "$json_output" | grep -o '"stargazerCount": *[0-9]*' | sed 's/.*: *//')
    total_issue_count=$(echo "$json_output" | grep -o '"totalCount": *[0-9]*' | sed 's/.*: *//')

    repo_link="https://github.com/$owner_repo"

    # Create CSV row
    echo "$repo_link,$total_issue_count,$star_count" >> "$CSV_FILE"
done

# Sort the CSV by star count (3rd column) in descending order, keeping the header
TEMP_FILE=$(mktemp)
head -n 1 "$CSV_FILE" > "$TEMP_FILE"
tail -n +2 "$CSV_FILE" | sort -t',' -k3 -nr >> "$TEMP_FILE"
mv "$TEMP_FILE" "$CSV_FILE"

echo "CSV file created: $CSV_FILE"