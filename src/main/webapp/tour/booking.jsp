<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Book a Tour</title>
  <link rel="icon" type="image/png" href="../logo3.png">
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="book-tour.css" />
</head>
<body class="add-admin-body">

  <div class="admin-card">
    <h2 class="form-title">Tropical Paradise</h2>

    <form action="booking" method="POST" class="admin-form">
      <div>
        <label for="fullName" class="label">Full Name</label>
        <input type="text" id="fullName" name="fullName" placeholder="John Doe" class="input" required />
      </div>

      <div>
        <label for="userName" class="label">Username</label>
        <input type="text" id="userName" name="userName" value="<%= session.getAttribute("username") %>" class="input" readonly />
      </div>

      <div>
        <label for="email" class="label">Email Address</label>
        <input type="email" id="email" name="email" placeholder="you@example.com" class="input" required />
      </div>

      <div>
        <label for="phone" class="label">Phone Number</label>
        <input type="tel" id="phone" name="phone" placeholder="071-1234567" class="input" required />
      </div>

      <div>
        <label for="tour" class="label">Tour</label>
        <input type="text" id="tour" name="tour" class="input" value="Tropical Paradise" readonly />
      </div>

      <div>
        <label for="tourGuide" class="label">Tour Guide</label>
        <input type="text" id="tourGuide" name="tourGuide" class="input" value="Animalia" readonly />
      </div>

      <div>
        <label for="peopleCount" class="label">Number of People</label>
        <input type="number" id="peopleCount" name="peopleCount" class="input" required />
      </div>

      <div>
        <label for="price" class="label">Payment (USD)</label>
        <input type="text" id="price" name="price" class="input" value="150" readonly />
      </div>

      <div>
        <label for="date" class="label">Preferred Date</label>
        <input type="date" id="date" name="date" class="input" required />
      </div>

      <div class="btn-group">
        <button type="submit" class="submit-btn">Confirm Booking</button>
        <a href="../tours/tours.html" class="cancel-btn">Cancel</a>
      </div>
    </form>
  </div>

</body>
</html>
