#!/usr/bin/env python3

from textwrap import dedent
import psycopg2
import sys

from psycopg2 import extras

def list_expenses():
    try:
        with psycopg2.connect(dbname='expenses') as connection:
            with connection.cursor(cursor_factory=extras.DictCursor) as cursor:
                cursor.execute('SELECT * FROM expenses;')

                expenses = cursor.fetchall()
    finally:
        connection.close()

    for expense in expenses:
        columns = [
            str(expense["id"]).rjust(3),
            str(expense["created_on"]),
            str(expense["amount"]).rjust(7),
            str(expense['memo'])
        ]
        print(" | ".join(columns))

def display_help():
    print(dedent("""
        An expense recording system

        Commands:

        add AMOUNT MEMO - record a new expense
        clear - delete all expenses
        list - list all expenses
        delete NUMBER - remove expense with id NUMBER
        search QUERY - list expenses with a matching memo field
    """).strip("\n"))

def add_expense(amount, memo):
    try:
        with psycopg2.connect(dbname='expenses') as connection:
            with connection.cursor(cursor_factory=extras.DictCursor) as cursor:
                cursor.execute('INSERT INTO expenses ' \
                '(amount, memo) ' \
                'VALUES ' \
                f"({amount}, '{memo}');")
    finally:
        connection.close()
    
def main():
    if len(sys.argv) > 1:
        command = sys.argv[1]
        if command == "list":
            list_expenses()
            return
        elif command == "add":
            if len(sys.argv) >= 4:
                amount = sys.argv[2]
                memo = sys.argv[3]
                add_expense(amount, memo)
                return
            else:
                print("You must provide an amount and memo.")
                return
    display_help()

if __name__ == '__main__':
    main()

