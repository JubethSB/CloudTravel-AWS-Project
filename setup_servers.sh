#!/bin/bash
# ------------------------------------------------------------------
# CloudTravel Project - Microservices Setup Script
# Author: Jubeth S B
# Description: Automated setup for Flights, Hotels, and VIP Services
# ------------------------------------------------------------------

# --- MACHINE 1: FLIGHTS SERVICE ---
# Run this on the EC2 Instance designated for M1
sudo su
apt update -y
apt install apache2 -y
systemctl start apache2
systemctl enable apache2

# Clean up default files
rm -rf /var/www/html/index.html

# Create Microservice Directory
mkdir -p /var/www/html/flights

# Deploy Application Code (Flight Status Board)
cat <<EOF > /var/www/html/flights/index.html
<!DOCTYPE html>
<html>
<head>
    <title>CloudTravel - Flights</title>
    <style>
        body { font-family: sans-serif; background-color: #f4f7f6; text-align: center; padding: 50px; }
        h1 { color: #2c3e50; }
        .container { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); max-width: 600px; margin: auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: left; }
        th { background-color: #3498db; color: white; }
        tr:hover { background-color: #f1f1f1; }
        .status { color: green; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <h1>✈️ Live Flight Status (Server M1)</h1>
        <p>Real-time flight data powered by AWS EC2.</p>
        <table>
            <tr><th>Flight</th><th>Destination</th><th>Status</th></tr>
            <tr><td>AI-202</td><td>Dubai (DXB)</td><td class="status">On Time</td></tr>
            <tr><td>BA-119</td><td>London (LHR)</td><td class="status">Boarding</td></tr>
            <tr><td>EK-505</td><td>New York (JFK)</td><td class="status">Delayed</td></tr>
        </table>
    </div>
</body>
</html>
EOF

# --- MACHINE 2: HOTELS SERVICE ---
# Run this on the EC2 Instance designated for M2
# (Repeat apt update/install apache2 commands as above)
mkdir -p /var/www/html/hotels

cat <<EOF > /var/www/html/hotels/index.html
<!DOCTYPE html>
<html>
<head>
    <title>CloudTravel - Hotels</title>
    <style>
        body { font-family: sans-serif; background-color: #fff3e0; text-align: center; padding: 50px; }
        h1 { color: #e67e22; }
        .card { background: white; padding: 20px; margin: 10px; border-radius: 8px; display: inline-block; width: 200px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        .price { color: #d35400; font-size: 1.2em; font-weight: bold; }
        button { background-color: #e67e22; color: white; border: none; padding: 10px; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <h1>🏨 Hotel Bookings (Server M2)</h1>
    <div class="card">
        <h3>Burj Al Arab</h3>
        <p>Dubai, UAE</p>
        <p class="price">$1200/night</p>
        <button>Book Now</button>
    </div>
    <div class="card">
        <h3>Grand Hyatt</h3>
        <p>Chennai, India</p>
        <p class="price">$150/night</p>
        <button>Book Now</button>
    </div>
</body>
</html>
EOF

# --- MACHINE 3: VIP SERVICE ---
# Run this on the EC2 Instance designated for M3
mkdir -p /var/www/html/vip

cat <<EOF > /var/www/html/vip/index.html
<!DOCTYPE html>
<html>
<head>
    <title>CloudTravel - VIP</title>
    <style>
        body { font-family: sans-serif; background-color: #1a1a1a; color: white; text-align: center; padding: 50px; }
        h1 { color: #f1c40f; }
        .vip-box { border: 2px solid #f1c40f; padding: 40px; max-width: 500px; margin: auto; border-radius: 10px; background-color: #333; }
        .badge { background-color: #f1c40f; color: black; padding: 5px 10px; border-radius: 5px; font-weight: bold; }
    </style>
</head>
<body>
    <div class="vip-box">
        <h1>👑 VIP Lounge (Server M3)</h1>
        <p><span class="badge">MEMBERS ONLY</span></p>
        <p>Welcome, Platinum Member.</p>
    </div>
</body>
</html>
EOF