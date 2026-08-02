# log_directory="D:/Bash_Scripting/logs/" 
# report_file="$log_directory/log_analysis_report.txt"
# error_patterns=("error" "fatal" "critical")
# find "$log_directory" -name "*.log" -mtime -1 -print0 | while IFS= read -r -d '' log_file 
# do
#     echo -e "\n========================================" >> "$report_file"
#     echo "Analyzing log file: $log_file" >> "$report_file"
#     echo -e "========================================\n" >> "$report_file"
#     for pattern in "${error_patterns[@]}"
#     do
#         echo "Searching $pattern logs in $log_file:" >> "$report_file"
#         grep -i "$pattern" "$log_file" >> "$report_file"
#         error_count=$(grep -i -c "$pattern" "$log_file")        
#         echo "Number of $pattern logs: $error_count" >> "$report_file"
#         echo -e "\n" >> "$report_file"
#         if [ "${error_count:-0}" -gt 10 ]; then
#             echo -e "⚠️ ACTION REQUIRED: Too many $pattern issues in $log_file\n"
#         fi
#     done
# done
# echo -e "Log analysis completed and report saved in $report_file"


log_directory="D:/Bash_Scripting/logs/" 
report_file="$log_directory/log_analysis_report.txt"
error_patterns=("error" "fatal" "critical")
find "$log_directory" -name "*.log" -mtime -1 -print0 | while IFS= read -r -d '' log_file 
do
    echo -e "\n========================================" >> "$report_file"
    echo "Analyzing log file: $log_file" >> "$report_file"
    echo -e "========================================\n" >> "$report_file"
    for pattern in "${error_patterns[@]}"
    do
        echo "Searching $pattern logs in $log_file:" >> "$report_file"
        grep -i "$pattern" "$log_file" >> "$report_file"
        error_count=$(grep -i -c "$pattern" "$log_file")        
        echo "Number of $pattern logs: $error_count" >> "$report_file"
        echo -e "\n" >> "$report_file"
        if [ "${error_count:-0}" -gt 10 ]; then
            echo -e "⚠️ ACTION REQUIRED: Too many $pattern issues in $log_file\n"
        fi
    done
done
echo -e "Log analysis completed and report saved in $report_file"