document.addEventListener("DOMContentLoaded", function () {

    const form = document.querySelector(".login-form");

    form.addEventListener("submit", function (event) {

        const newPassword =
            document.querySelector("input[name='newPassword']").value;

        const confirmPassword =
            document.querySelector("input[name='confirmPassword']").value;

        if (newPassword.length < 8) {

            alert("Password must be at least 8 characters");

            event.preventDefault();

            return;
        }

        if (newPassword !== confirmPassword) {

            alert("New Password and Confirm Password do not match");

            event.preventDefault();

            return;
        }
    });
});
