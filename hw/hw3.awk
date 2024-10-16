# hw3.awk
# ------------------------------------------------------------------------------
# Name:        Chance Hardman
# Date:        October 15, 2024
# Assignment:  Assignment 3 - CS 3030 Bash Script
# Description: This AWK script parses the `presidents.csv` file and groups the
#              records based on the century (1700s, 1800s, 1900s, 2000s).
# ------------------------------------------------------------------------------
BEGIN {
    # Set the field separator to comma
    FS = ",";  
    # Initialize counters for each century
    count1700 = 0;
    count1800 = 0;
    count1900 = 0;
    count2000 = 0;
}

{
    # Extract the year the president took office (assuming it's in the 5th field)
    year = substr($5, 1, 4);

    # Check the century and write the record to the corresponding file
    if (year >= 1700 && year < 1800) {
        print $0 >> "President1700.txt";
        count1700++;
    } else if (year >= 1800 && year < 1900) {
        print $0 >> "President1800.txt";
        count1800++;
    } else if (year >= 1900 && year < 2000) {
        print $0 >> "President1900.txt";
        count1900++;
    } else if (year >= 2000 && year < 2100) {
        print $0 >> "President2000.txt";
        count2000++;
    }
}

END {
    # Print the number of records for each century
    print "There are " count1700 " records from President1700.txt file";
    print "There are " count1800 " records from President1800.txt file";
    print "There are " count1900 " records from President1900.txt file";
    print "There are " count2000 " records from President2000.txt file";
}
