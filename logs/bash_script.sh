#!/bin/bash

# 1. Define Variables
# Note: Changed to Git Bash friendly forward slashes
log_directory="D:/Bash_Scripting/logs/" 
report_file="$log_directory/log_analysis_report.txt"
error_patterns=("error" "fatal" "critical")

# 2. Find log files and loop through them safely
# Find all .log files in the specified directory that were modified in the last 1 day.
# The `-print0` option outputs file names separated by a null character instead of spaces,
# which ensures that file names containing spaces, newlines, or special characters are handled safely.
# The output is piped into a while loop that reads each file name one by one.
# `IFS=` prevents trimming of leading/trailing whitespace,
# `read -r` avoids interpreting backslashes as escape characters,
# and `-d ''` tells read to use the null character as the delimiter (matching -print0).
# This combination ensures robust and safe processing of all file names.

find "$log_directory" -name "*.log" -mtime -1 -print0 | while IFS= read -r -d '' log_file 
do
    # Add visual separation for each log file in the report
    echo -e "\n========================================" >> "$report_file"
    echo "Analyzing log file: $log_file" >> "$report_file"
    echo -e "========================================\n" >> "$report_file"

    # 3. Iterate through each error pattern in the array and search for it in the current log file using grep command and '@' for all patterns stored in an array. 
    #The results are appended to the report file, and a count of occurrences is also included. 
    #If the count exceeds 10, an alert message is printed to the terminal.
    for pattern in "${error_patterns[@]}"
    do
        echo "Searching $pattern logs in $log_file:" >> "$report_file"
        
        # Output the actual log lines matching the pattern to the report (-i makes it case-insensitive)
        grep -i "$pattern" "$log_file" >> "$report_file"
        
        # Capture the count of the error pattern (-i makes it case-insensitive, -c counts the occurrences)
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