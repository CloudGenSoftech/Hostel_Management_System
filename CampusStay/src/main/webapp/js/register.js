// ======================================
// CampusStay Registration
// ======================================

// Get the registration form
const registerForm = document.querySelector(".register-form");

if (registerForm) {

    registerForm.addEventListener("submit", function (event) {

        // Get Password Fields
        const password = document.querySelector('input[name="password"]').value;
        const confirmPassword = document.querySelector('input[name="confirmPassword"]').value;

        // Password Validation
        if (password !== confirmPassword) {

            event.preventDefault();

            alert("Password and Confirm Password do not match.");

            return;

        }

        // Allow form submission to RegisterServlet
        // No success alert here because Java will decide
        // whether registration succeeds or fails.

    });

}
