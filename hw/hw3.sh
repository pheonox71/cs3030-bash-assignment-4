#!/usr/bin/env bash

################################################################################
# Name:        Chance Hardman
# Date:        October 15, 2024
# Assignment:  Assignment 3 - CS 3030 Bash Script
################################################################################

# DO NOT UPDATE
server_loc="http://icarus.cs.weber.edu/~hvalle/cs3030/"   # DO NOT CHANGE
custFolder="presidentData"  # DO NOT CHANGE

unset DFILE     # Data file
unset SFILE     # Sed File 
unset AFILE     # AWK File

################################################################################
# Help                                                                         #
################################################################################
Usage()
{
    echo "Usage: $0 [-s sedsrc] [-a awksrc] [-f inputFile]"
    exit 1
}

################################################################################
# Get file based on input from icarus server and timestamp the file            #
################################################################################
GetFile()
{
  printf "Task 2: Checking for data structure\n"

  # Get the current month (MM)
  current_month=$(date +"%m")

  # Define the full folder path for the data
  folder_path="$custFolder/$current_month"

  # Check if the folder exists, if not, create it
  if [[ ! -d $folder_path ]]; then
    echo -e "\tCustomer folder [$folder_path] is missing"
    echo -e "\tCreating folder"
    mkdir -p "$folder_path"
  fi

  # Log file for wget output
  log_file="log"

  # Download the file using wget and log the output
  echo -e "\tRetrieving $DFILE from Icarus Web server"
  wget -q "$server_loc$DFILE" -O "$folder_path/$DFILE" >> "$log_file" 2>&1

  # Check if the download was successful
  if [[ $? -eq 0 ]]; then
    echo -e "\tGot it"
  else
    echo -e "\tError: Failed to download $DFILE. Check $log_file for details."
    exit 1
  fi
}

################################################################################
# Update Date Format Using Sed                                                 #
################################################################################
UpdateFile()
{
  printf "Task 3: Updating date format\n"

  # Path to the file
  file_path="$custFolder/$current_month/$DFILE"

  # Apply the sed script to update the date format
  # Create a backup using the -i.bak option
  sed -i.bak -f "$SFILE" "$file_path"

  # Check if the sed command was successful
  if [[ $? -eq 0 ]]; then
    echo -e "\tDate format updated successfully."
  else
    echo -e "\tError: Failed to update the date format in $file_path"
    exit 1
  fi
}

################################################################################
# Create Files based on century                                                #
################################################################################
SplitFile()
{
  printf "Task 4: Splitting file based on century\n"

  # Path to the file
  file_path="$custFolder/$current_month/$DFILE"

  # Apply the awk script to split the file based on century
  awk -f "$AFILE" "$file_path"

  # Check if the awk command was successful
  if [[ $? -eq 0 ]]; then
    echo -e "\tSplitting completed successfully."
  else
    echo -e "\tError: Failed to split the file."
    exit 1
  fi
}

################################################################################
#  Main Script                                                                 #
################################################################################

# Check to see if help was called
if [[ "$1" == "--help" || "$1" == "-h" ]]; then
    Usage
fi

#### Task 1: capture user options using getopts
while getopts ":s:a:f:" opt; do
    case ${opt} in
        s)
            SFILE=$OPTARG
            ;;
        a)
            AFILE=$OPTARG
            ;;
        f)
            DFILE=$OPTARG
            ;;
        \?)
            echo "Invalid Option: -$OPTARG"
            Usage
            ;;
        :)
            echo "Error: -$OPTARG requires an argument."
            Usage
            ;;
    esac
done

# Check if all required options are provided
if [[ -z $SFILE || -z $AFILE || -z $DFILE ]]; then
    echo "Missing required parameters"
    Usage
fi

#### Task 2: Function to wget file from icarus WEB server, create folder and rename it
GetFile

#### Task 3: Function to apply sed script to update date format
UpdateFile

#### Task 4: Function to apply awk script (split by century)
SplitFile

echo "Bye"
exit 0
