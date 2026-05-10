#!/bin/bash
# ============================================================
# BDA Practical - Hadoop HDFS Commands
# Run these commands ONE BY ONE in your terminal
# ============================================================

# STEP 1: Create directories in HDFS
hdfs dfs -mkdir /user
hdfs dfs -mkdir /user/test

# STEP 2: Create a sample text file locally
echo "Hello Hadoop" > sample.txt

# STEP 3: Upload the file to HDFS
hdfs dfs -put sample.txt /user/test/

# STEP 4: List files in HDFS directory
hdfs dfs -ls /user/test/

# STEP 5: Read the file content from HDFS
hdfs dfs -cat /user/test/sample.txt

# STEP 6: Copy file from HDFS back to local (optional)
hdfs dfs -get /user/test/sample.txt sample_downloaded.txt

# STEP 7: Check HDFS disk usage
hdfs dfs -du -h /user/test/

# STEP 8: Delete file from HDFS (optional, for cleanup)
# hdfs dfs -rm /user/test/sample.txt

echo "Done! HDFS operations completed successfully."
