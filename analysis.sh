#!/bin/bash

# Function to generate a summary for a given directory
generate_summary() {
    local DIR=$1
    local SUMMARY_FILE="$DIR/summary.md"
    
    echo "--- Generating summary for directory: $DIR ---"
    
    # 1. Initialize content for the summary
    SUMMARY_CONTENT="# Summary for $DIR\n\n"
    
    # 2. Summarize files in the current directory
    echo "  -> Summarizing files in $DIR..."
    # Use a process substitution to read files and generate summary content
    SUMMARY_CONTENT+="$(find "$DIR" -maxdepth 1 -type f -print | while IFS= read -r FILE; do
        # Read the file content for summary
        CONTENT=$(cat "$FILE")
        # Simple summary generation based on file type/size/first lines
        SUMMARY_CONTENT+="## File: $FILE\n"
        # Attempt to provide a more meaningful summary based on file extension/name
        if [[ "$FILE" =~ \.(c|cpp|h)$ ]]; then
            SUMMARY_CONTENT+="*   **Summary:** This file appears to be a C/C++ source or header file, likely containing core logic or definitions.\n"
        elif [[ "$FILE" =~ \.(ts|js)$ ]]; then
            SUMMARY_CONTENT+="*   **Summary:** This file appears to be a JavaScript/TypeScript module, likely handling client-side logic or API interactions.\n"
        elif [[ "$FILE" =~ \.md$ ]]; then
            SUMMARY_CONTENT+="*   **Summary:** This file is documentation, providing high-level information about the module.\n"
        else
            SUMMARY_CONTENT+="*   **Summary:** This file is a general component/module. Its content suggests it handles [Analyze the first few lines of $FILE].\n"
        fi
        SUMMARY_CONTENT+="*   **Content Snippet:** $(echo "$CONTENT" | head -n 5 | sed 's/^[[:space:]]*//' | tr '\n' ' ') \n\n"
    done)
    
    # 3. Summarize subfolders (recursively)
    echo "  -> Summarizing subfolders in $DIR..."
    SUBFOLDERS_CONTENT=""
    find "$DIR" -maxdepth 1 -type d -not -name "$DIR" | while read -r SUBDIR; do
        # Check for existing summary.md in subfolder
        SUB_SUMMARY_PATH="$SUBDIR/summary.md"
        if [ -f "$SUB_SUMMARY_PATH" ]; then
            # Read the existing summary.md content
            SUB_SUMMARY_CONTENT=$(cat "$SUB_SUMMARY_PATH")
            SUBFOLDERS_CONTENT+="### Subfolder: $SUBDIR\n"
            SUBFOLDERS_CONTENT+="*   **Summary:** The subfolder summary is available in $SUBDIR/summary.md.\n"
            SUBFOLDERS_CONTENT+="\n---\n\n$SUB_SUMMARY_CONTENT\n\n"
        else
            SUBFOLDERS_CONTENT+="### Subfolder: $SUBDIR\n*   **Summary:** No summary.md found yet, or the subfolder is empty.\n\n"
        fi
    done
    
    # 4. Combine and write the final summary
    FINAL_SUMMARY="$SUMMARY_CONTENT$SUBFOLDERS_CONTENT"
    echo "$FINAL_SUMMARY"
}
# Main loop: Find all directories and run the summary function on each one
find . -type d -exec sh -c 'generate_summary "$0"' {} \;
echo "--- Summary generation complete ---"