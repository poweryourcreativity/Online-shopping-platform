<%--
  Created by IntelliJ IDEA.
  User: 19767
  Date: 2018/11/30
  Time: 17:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<nav class="navbar navbar-default" role="navigation">
    <div class="container-fluid">
        <div class="navbar-header">
            <a class="navbar-brand" href="index.jsp">蛋糕店后台</a>
        </div>
        <div>
            <ul class="nav navbar-nav">
                <li ><a href="/admin/order_list">订单管理</a></li>
                <li ><a href="/admin/user_list">客户管理</a></li>
                <li ><a href="/admin/goods_list">商品管理</a></li>
                <li ><a href="/admin/type_list">类目管理</a></li>
                <li><a href="/user_logout">退出</a></li>
            </ul>
        </div>
    </div>
</nav>
<style>
    .navbar-default {
        background-color: #fff0f0;
        border: none;
        box-shadow: 0 2px 8px rgba(255, 192, 203, 0.3);
    }
    .navbar-brand {
        font-weight: bold;
        color: #ff6b88 !important;
        font-size: 20px;
    }
    .navbar-nav > li > a {
        padding: 15px 25px;
        color: #ff8fa2 !important;
        transition: all 0.3s ease;
        font-size: 16px;
    }
    .navbar-nav > li > a:hover {
        color: #ff4d6d !important;
        background-color: #fff5f6 !important;
    }
    .nav > li {
        position: relative;
    }
    .nav > li:after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        width: 0;
        height: 2px;
        background: #ff6b88;
        transition: all 0.3s ease;
    }
    .nav > li:hover:after {
        width: 100%;
        left: 0;
    }

    body {
        background-color: #fff9f9;
    }
    .container {
        background-color: #ffffff;
        border-radius: 8px;
        box-shadow: 0 0 15px rgba(255, 182, 193, 0.2);
        padding: 20px;
        margin-top: 20px;
    }
</style>

