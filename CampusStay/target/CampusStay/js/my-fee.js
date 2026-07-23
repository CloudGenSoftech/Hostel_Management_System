document.addEventListener("DOMContentLoaded", function () {

    const rows = document.querySelectorAll(".fee-data-row");

    let totalAmount = 0;
    let pendingAmount = 0;

    rows.forEach(function (row) {

        const amountCell = row.querySelector(".fee-amount");
        const statusCell = row.querySelector(".fee-status");

        if (amountCell && statusCell) {

            const amount = parseFloat(
                amountCell.dataset.amount
            );

            const status = statusCell.textContent.trim();

            totalAmount += amount;

            if (status === "PENDING") {
                pendingAmount += amount;
                statusCell.classList.add("status-pending");
            }

            if (status === "PAID") {
                statusCell.classList.add("status-paid");
            }

            if (status === "FAILED") {
                statusCell.classList.add("status-failed");
            }
        }
    });

    const totalBox = document.getElementById("totalAmount");
    const pendingBox = document.getElementById("pendingAmount");

    if (totalBox) {
        totalBox.textContent = "₹" + totalAmount.toFixed(2);
    }

    if (pendingBox) {
        pendingBox.textContent = "₹" + pendingAmount.toFixed(2);
    }
});
