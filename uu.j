<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tra cứu giá hoa quả</title>
    <style>
        body {
            font-family: "Times New Roman", Times, serif;
            margin: 30px;
        }
        h1 {
            font-size: 28px;
            margin-bottom: 15px;
        }
        input {
            padding: 4px;
            font-size: 16px;
        }
        button {
            padding: 4px 10px;
            font-size: 16px;
            cursor: pointer;
        }
        #ket_qua {
            font-size: 22px;
            font-weight: bold;
            margin-top: 15px;
        }
    </style>
</head>
<body>

    <h1>Giá hoa quả</h1>
    
    <input type="text" id="ten_hoa_qua" placeholder="Nhập tên hoa quả...">
    <button onclick="xemGia()">Xem giá</button>
    
    <p id="ket_qua"></p>

    <script>
        function xemGia() {
            let ten = document.getElementById("ten_hoa_qua").value.trim();
            let gia = "";

            switch (ten.toLowerCase()) {
                case "ổi":
                    gia = "20000 VND/kg";
                    break;
                case "dưa hấu":
                    gia = "20000 VND/kg";
                    break;
                case "táo":
                    gia = "30000 VND/kg";
                    break;
                case "cam":
                    gia = "40000 VND/kg";
                    break;
                case "chôm chôm":
                    gia = "40000 VND/kg";
                    break;
                case "măng cụt":
                    gia = "50000 VND/kg";
                    break;
                default:
                    gia = "Tìm không thấy";
            }

            document.getElementById("ket_qua").innerText = gia;
        }
    </script>

</body>
</html>
