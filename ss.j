<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tính số ngày trong tháng</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
        }
        input {
            padding: 5px;
            width: 150px;
        }
        button {
            padding: 5px 10px;
            cursor: pointer;
        }
        #ketQua {
            margin-top: 15px;
            font-weight: bold;
            font-size: 18px;
        }
    </style>
</head>
<body>

    <form onsubmit="return false;">
        <input type="number" id="thang" placeholder="Nhập tháng (1-12)">
        <button type="button" onclick="tinhSoNgay()">Tính số ngày</button>
    </form>

    <div id="ketQua"></div>

    <script>
        function tinhSoNgay() {
            let thang = parseInt(document.getElementById("thang").value);
            let thongBao = "";

            switch (thang) {
                case 1:
                case 3:
                case 5:
                case 7:
                case 8:
                case 10:
                case 12:
                    thongBao = "Tháng " + thang + " có 31 ngày";
                    break;
                case 4:
                case 6:
                case 9:
                case 11:
                    thongBao = "Tháng " + thang + " có 30 ngày";
                    break;
                case 2:
                    thongBao = "Tháng 2 có 28 hoặc 29 ngày";
                    break;
                default:
                    thongBao = "Vui lòng nhập tháng hợp lệ (từ 1 đến 12)!";
            }

            document.getElementById("ketQua").innerText = thongBao;
        }
    </script>

</body>
</html>
