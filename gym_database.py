import mysql.connector

# Connect to the database
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Offset852456!",
    database="gym_database"
)

cursor = conn.cursor()


def view_members():
    cursor.execute("SELECT * FROM Member")
    results = cursor.fetchall()
    print("\nAll Members:")
    for row in results:
        print(f"ID: {row[0]}, Name: {row[1]}, Age: {row[2]}")


def add_member():
    name = input("Enter member name: ")
    age = input("Enter member age: ")
    sql = "INSERT INTO Member (name, age) VALUES (%s, %s)"
    cursor.execute(sql, (name, age))
    conn.commit()
    print(f"Member '{name}' added successfully.")


def update_member_age():
    member_id = input("Enter member ID to update: ")
    new_age = input("Enter new age: ")
    sql = "UPDATE Member SET age = %s WHERE member_id = %s"
    cursor.execute(sql, (new_age, member_id))
    conn.commit()
    print(f"Member ID {member_id} age updated to {new_age}.")


def delete_member():
    member_id = input("Enter member ID to delete: ")
    sql = "DELETE FROM Member WHERE member_id = %s"
    cursor.execute(sql, (member_id,))
    conn.commit()
    print(f"Member ID {member_id} deleted successfully.")


def count_members():
    cursor.execute("SELECT COUNT(*) FROM Member")
    result = cursor.fetchone()  # fetchone since COUNT returns one row
    print(f"Total members: {result[0]}")


def filter_members_by_age():
    age_limit = input("Enter minimum age: ")
    sql = "SELECT * FROM Member WHERE age >= %s"
    cursor.execute(sql, (age_limit,))
    results = cursor.fetchall()
    print(f"\nMembers aged {age_limit} and above:")
    for row in results:
        print(f"ID: {row[0]}, Name: {row[1]}, Age: {row[2]}")

# Example execution
#view_members()
#add_member()
#view_members()
#update_member_age()
delete_member()
#count_members()
#filter_members_by_age()

# Close cursor and connection
cursor.close()
conn.close()