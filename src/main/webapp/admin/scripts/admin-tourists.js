/**
 * 
 */

function openModal() {
    document.getElementById('touristModal').classList.remove('hidden');
}

function closeModal() {
    document.getElementById('touristModal').classList.add('hidden');
}

function openEditModal(button) {
    const row = button.closest('tr');

    // Get data-* attributes
    const username = row.dataset.username;
    const password = row.dataset.password;

    // Fill the form fields
    const cells = row.querySelectorAll('td');
    const id = cells[0].textContent.trim();
    const name = cells[1].textContent.trim();
    const imageSrc = cells[2].querySelector('img').getAttribute('src');
    const email = cells[4].textContent.trim();
    const country = cells[6].textContent.trim();
    const phone = cells[7].textContent.trim();
    const gender = cells[8].textContent.trim();

    // Set values in the form
    document.getElementById('touristId').value = id;
    document.getElementById('name').value = name;
    document.getElementById('username').value = username;
    document.getElementById('email').value = email;
    document.getElementById('password').value = password;
    document.getElementById('country').value = country;
    document.getElementById('phone').value = phone;

    // Update form labels
    document.getElementById('form-title').innerHTML = "Edit Tourist Details";
    document.getElementById('tourist-btn').innerHTML = "Save Changes";

    // Set action
    document.getElementById('action').value = "update";

    // Hide username/password fields while editing
    document.getElementById('username-group').style.display = 'none';
    document.getElementById('password-group').style.display = 'none';

    // Open modal
    document.getElementById('touristModal').classList.remove('hidden');
}

function searchById() {
    const id = document.getElementById('searchId2').value.trim();

    if (id === "") {
        alert("Please enter a Tourist ID to search.");
        return;
    }

    const xhr = new XMLHttpRequest();
    xhr.open('POST', 'tourist?action=searchById', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

    xhr.onload = function () {
        if (xhr.status === 200) {
            // Replace only the table body, not the header
            document.getElementById('touristTableBody').innerHTML = xhr.responseText;
        } else {
            console.error("Error: " + xhr.status);
            alert("Error fetching tourist data.");
        }
    };

    xhr.send('id=' + encodeURIComponent(id));
}

function resetTable() {
    window.location.href = 'tourist';
}
