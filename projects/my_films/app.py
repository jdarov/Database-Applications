import psycopg2
from psycopg2 import extras

try:
    with psycopg2.connect(dbname='films') as connection:
        with connection.cursor(cursor_factory=extras.DictCursor) as cursor:

            cursor.execute("SELECT genre, count(id) " \
            "FROM films " \
            "WHERE duration < 110 " \
            "GROUP BY genre;")

            genres = cursor.fetchall()
finally:
    connection.close()

print(f'Connection is closed: {connection.closed == 1}')

for genre in genres:
    print(genre['genre'] + f': # of films {genre['count']}')