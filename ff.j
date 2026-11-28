<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kiểm tra năm nhuận</title>
</head>
<body>
    <script>
        let year = parseInt(prompt("Nhập vào năm cần kiểm tra:"));
        
        let isLeapYear = false;
        if ((year % 400 == 0) || (year % 4 == 0 && year % 100 != 0)) {
            isLeapYear = true;
        }

        if (isLeapYear) {
            alert(year + ": năm nhuận");
        } else {
            alert(year + ": năm không nhuận");
        }
    </script>
</body>
</html>
