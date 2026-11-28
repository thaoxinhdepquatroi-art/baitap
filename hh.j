<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Menu hai cấp</title>
    <script src="https://jquery.com"></script>
    <style>
        .menu-container {
            width: 220px;
            font-family: Arial, sans-serif;
            font-size: 14px;
        }
        .menu_theloai {
            background-color: #cccccc;
            color: #222222;
            font-weight: bold;
            padding: 10px 15px;
            border-bottom: 1px solid #999999;
            cursor: pointer;
        }
        .menu_theloai:hover {
            background-color: #bbbbbb;
        }
        .menu_nhom {
            background-color: #3a3a3a;
        }
        .menu_nhom a {
            display: block;
            color: #ffffff;
            text-decoration: none;
            padding: 8px 15px;
            border-bottom: 1px solid #555555;
        }
        .menu_nhom a:hover {
            background-color: #555555;
        }
    </style>
</head>
<body>
    <div class="menu-container">
        <div class="menu_theloai">Đời sống</div>
        <div class="menu_nhom">
            <a href="?idTL=15">Hoa hậu</a>
            <a href="?idTL=16">Nghệ sĩ</a>
            <a href="?idTL=17">Mỹ thuật</a>
        </div>

        <div class="menu_theloai">Giải trí</div>
        <div class="menu_nhom">
            <a href="?idTL=18">Âm nhạc</a>
            <a href="?idTL=19">Thời trang</a>
            <a href="?idTL=20">Điện ảnh</a>
        </div>

        <div class="menu_theloai">Thể thao</div>
        <div class="menu_nhom">
            <a href="?idTL=21">Bóng đá</a>
            <a href="?idTL=22">Tennis</a>
            <a href="?idTL=23">Các môn khác</a>
        </div>
    </div>

    <script>
        $(document).ready(function () {
            $(".menu_nhom").hide();
            $(".menu_theloai").click(function () {
                $(this).next().slideToggle();
            });
        });
    </script>
</body>
</html>
