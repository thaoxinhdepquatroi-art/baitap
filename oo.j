<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Ứng dụng Quản lý sản phẩm</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
        }
        input {
            padding: 6px;
            width: 220px;
        }
        button {
            padding: 6px 12px;
            cursor: pointer;
        }
        table {
            width: 450px;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f4f4f4;
        }
        #thongBao {
            margin-top: 10px;
            color: green;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <h3>Thêm mới sản phẩm</h3>
    <form onsubmit="return false;">
        <input type="text" id="tenSanPham" placeholder="Tên sản phẩm mới">
        <button type="button" onclick="themSanPham()">Thêm</button>
    </form>
    <div id="thongBao"></div>

    <h3>Danh sách sản phẩm</h3>
    <table>
        <thead>
            <tr>
                <th>STT</th>
                <th>Tên sản phẩm</th>
                <th>Thao tác</th>
            </tr>
        </thead>
        <tbody id="bangSanPham"></tbody>
    </table>

    <script>
        let danhSachSanPham = ["Sony Xperia", "Samsung Galaxy", "Nokia 6", "Xiaomi Redmi Note 4", "Apple iPhone 6S"];

        function hienThiSanPham() {
            let html = "";
            for (let i = 0; i < danhSachSanPham.length; i++) {
                html += `
                    <tr>
                        <td>${i + 1}</td>
                        <td>${danhSachSanPham[i]}</td>
                        <td>
                            <button type="button" onclick="suaSanPham(${i})">Sửa</button>
                            <button type="button" onclick="xoaSanPham(${i})">Xoá</button>
                        </td>
                    </tr>
                `;
            }
            document.getElementById("bangSanPham").innerHTML = html;
        }

        function themSanPham() {
            let input = document.getElementById("tenSanPham");
            let tenMoi = input.value.trim();
            let thongBao = document.getElementById("thongBao");

            if (tenMoi === "") {
                thongBao.style.color = "red";
                thongBao.innerText = "Vui lòng nhập tên sản phẩm!";
                return;
            }

            danhSachSanPham.push(tenMoi);
            input.value = "";
            thongBao.style.color = "green";
            thongBao.innerText = "Đã thêm sản phẩm: " + tenMoi;
            hienThiSanPham();
        }

        function suaSanPham(index) {
            let tenMoi = prompt("Nhập tên mới cho sản phẩm:", danhSachSanPham[index]);
            if (tenMoi !== null && tenMoi.trim() !== "") {
                danhSachSanPham[index] = tenMoi.trim();
                document.getElementById("thongBao").style.color = "green";
                document.getElementById("thongBao").innerText = "Đã cập nhật tên sản phẩm!";
                hienThiSanPham();
            }
        }

        function xoaSanPham(index) {
            let tenBiXoa = danhSachSanPham[index];
            danhSachSanPham.splice(index, 1);
            document.getElementById("thongBao").style.color = "green";
            document.getElementById("thongBao").innerText = "Đã xoá sản phẩm: " + tenBiXoa;
            hienThiSanPham();
        }

        hienThiSanPham();
    </script>

</body>
</html>
