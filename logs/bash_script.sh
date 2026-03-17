#!/bin/bash

# 1. Define Variables
# Note: Changed to Git Bash friendly forward slashes
log_directory="D:/Bash_Scripting/logs/" 
report_file="$log_directory/log_analysis_report.txt"
error_patterns=("error" "fatal" "critical")

# 2. Find log files and loop through them safely
find "$log_directory" -name "*.log" -mtime -1 | while IFS= read -r log_file
do
    # Add visual separation for each log file in the report
    echo -e "\n========================================" >> "$report_file"
    echo "Analyzing log file: $log_file" >> "$report_file"
    echo -e "========================================\n" >> "$report_file"

    # 3. Iterate through each error pattern in the array
    for pattern in "${error_patterns[@]}"
    do
        echo "Searching $pattern logs in $log_file:" >> "$report_file"
        
        # Output the actual log lines matching the pattern to the report (-i makes it case-insensitive)
        grep -i "$pattern" "$log_file" >> "$report_file"
        
        # Capture the count of the error pattern (-i makes it case-insensitive)
        error_count=$(grep -i -c "$pattern" "$log_file")
        
        # Append the count to the report
        echo "Number of $pattern logs: $error_count" >> "$report_file"
        echo -e "\n" >> "$report_file"

        # 4. Conditional Alert
        if [ "${error_count:-0}" -gt 10 ]; then
            echo -e "⚠️ ACTION REQUIRED: Too many $pattern issues in $log_file\n"
        fi
    done
done

# 5. Print a final confirmation to the terminal
echo -e "Log analysis completed and report saved in $report_file"