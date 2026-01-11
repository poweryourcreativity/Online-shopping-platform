<%--
  Created by IntelliJ IDEA.
  User: 19767
  Date: 2018/11/19
  Time: 15:03
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>商品列表</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <link type="text/css" rel="stylesheet" href="css/bootstrap.css">
    <link type="text/css" rel="stylesheet" href="css/style.css">
    <script type="text/javascript" src="js/jquery.min.js"></script>
    <script type="text/javascript" src="js/bootstrap.min.js"></script>
    <script type="text/javascript" src="layer/layer.js"></script>
    <script type="text/javascript" src="js/cart.js"></script>

    <style>
        /* 热销推荐标题样式 */
        .alert-danger, .alert-info {
            background: linear-gradient(45deg, #ffe6ea, #fff0f2);
            border: none;
            padding: 15px 25px;
            margin: 30px 0;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(255, 182, 193, 0.2);
            color: #ff6b88;
            font-size: 20px;
            font-weight: 600;
        }

        /* 商品网格布局 */
        .gallery-grids {
            display: flex;
            flex-wrap: wrap;
            margin: -10px;  /* 抵消子元素的margin */
        }

        .gallery-grid {
            padding: 10px;
            margin: 0;  /* 移除原有的margin */
            float: none;  /* 移除float */
        }

        /* 商品卡片样式 */
        .gallery-grid > a {
            display: block;
            overflow: hidden;
            border-radius: 8px;
        }

        .gallery-grid > a img {
            width: 100%;
            height: auto;
            transition: transform 0.3s ease;
        }

        .gallery-grid > a:hover img {
            transform: scale(1.05);
        }

        /* 商品信息样式 */
        .galy-info {
            padding: 15px;
            background: #fff;
            border-radius: 0 0 8px 8px;
        }

        .prices h5 {
            color: #ff4d6d;
            font-size: 18px;
            font-weight: bold;
        }

        /* 操作按钮样式 */
        .gallery-info {
            background: rgba(255, 255, 255, 0.95);
        }

        .gallery-info a.shop {
            background: linear-gradient(45deg, #ff6b88, #ff8fa2);
            border: none;
            padding: 8px 15px;
            border-radius: 20px;
            color: #fff;
            transition: all 0.3s ease;
        }

        .gallery-info a.shop:hover {
            background: linear-gradient(45deg, #ff4d6d, #ff6b88);
            transform: scale(1.05);
        }


             /* 热销推荐标题样式 */
         .alert-danger, .alert-info {
             background: linear-gradient(45deg, #ffe6ea, #fff0f2);
             border: none;
             padding: 15px 25px;
             margin: 30px 0;
             border-radius: 8px;
             box-shadow: 0 3px 10px rgba(255, 182, 193, 0.2);
             color: #ff6b88;
             font-size: 20px;
             font-weight: 600;
         }

        /* 商品网格布局 */
        .gallery-grids {
            display: flex;
            flex-wrap: wrap;
            margin: -10px;  /* 抵消子元素的margin */
        }

        .gallery-grid {
            padding: 10px;
            margin: 0;  /* 移除原有的margin */
            float: none;  /* 移除float */
        }

        /* 商品卡片样式 */
        .gallery-grid > a {
            display: block;
            overflow: hidden;
            border-radius: 8px;
        }

        .gallery-grid > a img {
            width: 100%;
            height: auto;
            transition: transform 0.3s ease;
        }

        .gallery-grid > a:hover img {
            transform: scale(1.05);
        }

        /* 商品信息样式 */
        .galy-info {
            padding: 15px;
            background: #fff;
            border-radius: 0 0 8px 8px;
        }

        .prices h5 {
            color: #ff4d6d;
            font-size: 18px;
            font-weight: bold;
        }

         /*操作按钮样式*/
        .gallery-info {
            background: #8c8c8c;
        }

        .gallery-info a.shop {
            background: linear-gradient(45deg, #ff6b88, #ff8fa2);
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            color: #fff;
            transition: all 0.3s ease;
            font-color:black;
        }

        .gallery-info a.shop:hover {
            background: linear-gradient(45deg, #ff4d6d, #ff6b88);
            transform: scale(1.05);
        }

    </style>

</head>
<body>
<!--header-->
<jsp:include page="/header.jsp">
    <jsp:param name="flag" value="1"></jsp:param>
</jsp:include>
<!--banner-->

<div class="banner">
    <div class="container">
        <div id="carousel-example-generic" class="carousel slide" data-ride="carousel">
            <!-- Indicators -->
            <ol class="carousel-indicators" id="olnum">
                <c:forEach items="${scroll}" var="g" varStatus="status">
                    <c:choose>
                        <c:when test="${status.first}">
                            <li data-target="#carousel-example-generic" data-slide-to="0" class="active"></li>
                        </c:when>
                        <c:otherwise>
                            <li data-target="#carousel-example-generic" data-slide-to="${status.index}"></li>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>
            </ol>

            <!-- Wrapper for slides -->
            <div class="carousel-inner" role="listbox" id="lunbotu" style="width: 1242px; height: 432px;">
                <c:forEach items="${scroll}" var="g" varStatus="status">
                    <c:choose>
                        <c:when test="${status.first}">
                            <div class="item active">
                                <h2 class="hdng"><a href="/goods_detail?id=${g.id}">${g.name}</a><span></span></h2>
                                <p>今日精选推荐</p>
                                <a class="banner_a" href="javascript:;" onclick="buy(${g.id})">立刻购买</a>
                                <div class="banner-text">
                                    <a href="/goods_detail?id=${g.id}">
                                        <img src="${g.cover}" alt="${g.name}" width="350" height="350">
                                    </a>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="item">
                                <h2 class="hdng"><a href="/goods_detail?id=${g.id}">${g.name}</a><span></span></h2>
                                <p>今日精选推荐</p>
                                <a class="banner_a" href="javascript:;" onclick="buy(${g.id})">立刻购买</a>
                                <div class="banner-text">
                                    <a href="/goods_detail?id=${g.id}">
                                        <img src="${g.cover}" alt="${g.name}" width="350" height="350">
                                    </a>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </c:forEach>
            </div>

            <!-- Controls -->
            <%--<a class="left carousel-control" href="#carousel-example-generic" role="button" data-slide="prev">
                <span class="glyphicon glyphicon-chevron-left" aria-hidden="true"></span>
                <span class="sr-only">Previous</span>
            </a>
            <a class="right carousel-control" href="#carousel-example-generic" role="button" data-slide="next">
                <span class="glyphicon glyphicon-chevron-right" aria-hidden="true"></span>
                <span class="sr-only">Next</span>
            </a>--%>
        </div>
    </div>
</div>

<!--//banner-->

<div class="subscribe2"></div>

<!--gallery-->
<div class="gallery">
    <div class="container">
        <div class="alert alert-danger">热销推荐</div>
        <div class="gallery-grids">
            <c:forEach items="${hotList}" var="g">
                <div class="col-md-4 gallery-grid glry-two">
                    <a href="/goods_detail?id=${g.id}">
                        <img src="${g.cover}" class="img-responsive" alt="${g.name}" width="350" height="350"/>
                    </a>
                    <div class="gallery-info galrr-info-two">
                        <p>
                            <span class="glyphicon glyphicon-eye-open" aria-hidden="true"></span>
                            <a href="/goods_detail?id=${g.id}">查看详情</a>
                        </p>
                        <a class="shop" href="javascript:;" onclick="buy(${g.id})">立刻购买</a>
                        <div class="clearfix"></div>
                    </div>
                    <div class="galy-info">
                        <p>${g.typeName} > ${g.name}</p>
                        <div class="galry">
                            <div class="prices">
                                <h5 class="item_price">¥ ${g.price}</h5>
                            </div>
                            <div class="clearfix"></div>
                        </div>
                    </div>
                </div>
            </c:forEach>


        </div>

        <div class="clearfix"></div>
        <div class="alert alert-info">新品推荐</div>
        <div class="gallery-grids">
            <c:forEach items="${newList}" var="g">
                <div class="col-md-3 gallery-grid ">
                    <a href="/goods_detail?id=${g.id}">
                        <img src="${g.cover}" class="img-responsive" alt="${g.name}"/>
                    </a>
                    <div class="gallery-info">
                        <p>
                            <span class="glyphicon glyphicon-eye-open" aria-hidden="true"></span>
                            <a href="/goods_detail?id=${g.id}">查看详情</a>
                        </p>
                        <a class="shop" href="javascript:;" onclick="buy(${g.id})">立刻购买</a>
                        <div class="clearfix"></div>
                    </div>
                    <div class="galy-info">
                        <p>${g.typeName} > ${g.name}</p>
                        <div class="galry">
                            <div class="prices">
                                <h5 class="item_price">¥ ${g.price}</h5>
                            </div>
                            <div class="clearfix"></div>
                        </div>
                    </div>
                </div>
            </c:forEach>


        </div>
    </div>
</div>
<!--//gallery-->

<!--subscribe-->
<div class="subscribe"></div>
<!--//subscribe-->


<!--footer-->
<jsp:include page="/footer.jsp"></jsp:include>
</body>
</html>