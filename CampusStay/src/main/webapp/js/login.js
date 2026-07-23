// =============================
// CampusStay Login Page
// =============================

const loginForm = document.querySelector(".login-form");

loginForm.addEventListener("submit", function(event){

    const username = document.getElementById("username").value.trim();

    const password = document.getElementById("password").value.trim();

    if(username === "" || password === ""){

        event.preventDefault();

        alert("Please enter Username and Password.");

        return;
    }

    if(password.length < 6){

        event.preventDefault();

        alert("Password must contain at least 6 characters.");

        return;
    }

    // If validation passes,
    // DO NOT call event.preventDefault()
    // The form will automatically submit to LoginServlet.
});
