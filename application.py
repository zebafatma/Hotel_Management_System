from flask import Flask, render_template, request, redirect
import mysql.connector

app = Flask(__name__)

# MySQL Connection
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="zebadbms",
    database="hoteldb"
)
cursor = conn.cursor(dictionary=True)

# Routes
@app.route('/')
def home():
    return render_template('index.html')

@app.route('/rooms')
def rooms():
    cursor.execute("SELECT * FROM Room")
    rooms = cursor.fetchall()
    return render_template('rooms.html', rooms=rooms)

@app.route('/bookings')
def bookings():
    cursor.execute("SELECT * FROM Booking")
    bookings = cursor.fetchall()
    return render_template('booking.html', bookings=bookings)

@app.route('/maintenance')
def maintenance():
    cursor.execute("SELECT * FROM maintenance")
    issues = cursor.fetchall()
    return render_template('maintenance.html', issues=issues)

if __name__ == '__main__':
    app.run(debug=True)
