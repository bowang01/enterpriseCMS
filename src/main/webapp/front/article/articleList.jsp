<%@ page import="com.enterprise.entity.ArticleCategory" %>
<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@include file="/front/common/common.jsp" %>
<body>
<%@include file="/front/common/navigation.jsp" %>
<div class="page-hero">
    <h1>新闻动态</h1>
    <div class="breadcrumb-modern"><a href="<%=path%>/index">首页</a> / 新闻动态</div>
</div>
<div class="warp_main">
    <div class="warp_left">
        <div class="warp_left_box">
            <h3>新闻动态</h3>
            <ul>
                <c:forEach var="item" items="<%=SystemManage.getInstance().getArticleCategory()%>">
                    <li <c:if test="${!empty code && code eq item.code}">class="active"</c:if>><a href="<%=path%>/article/${item.code}">${item.catename}</a></li>
                </c:forEach>
            </ul>
        </div>
    </div>
    <div class="warp_right">
        <c:forEach var="item" items="${pager.list}">
            <div class="article_item">
                <h2><a href="<%=path%>/article/${item.id}">${item.title}</a></h2>
                <p class="article_item_message">${item.createtime} | 分类：${item.catename} | 浏览量：${item.hit}</p>
                <a href="<%=path%>/article/${item.id}"><span>${item.description}…</span></a>
            </div>
        </c:forEach>
        <div style="margin-top: 24px;">
            <%@include file="/front/common/page.jsp" %>
        </div>
    </div>
</div>
<%@include file="/front/common/foot.jsp" %>
