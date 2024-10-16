# ------------------------------------------------------------------------------
# Name:        Chance Hardman
# Date:        October 15, 2024
# Assignment:  Assignment 3 - CS 3030 Bash Script
# ------------------------------------------------------------------------------
#
# Substitution for date format from dd/mm/yyyy to dd.mm.yyyy

s/\([0-9][0-9]*\)\/\([0-9][0-9]*\)\/\([0-9][0-9][0-9][0-9]\)/\1.\2.\3/g
