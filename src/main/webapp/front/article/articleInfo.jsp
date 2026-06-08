<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@include file="/front/common/common.jsp" %>
<body>
<%@include file="/front/common/navigation.jsp" %>
<div class="page-hero">
    <h1>${e.title}</h1>
    <div class="breadcrumb-modern">
        <a href="<%=path%>/index">首页</a> /
        <a href="<%=path%>/article">新闻动态</a> /
        ${e.catename}
    </div>
</div>
<div class="warp_main">
    <div class="warp_left">
        <div class="warp_left_box">
            <h3>新闻动态</h3>
            <ul>
                <c:forEach var="item" items="<%=SystemManage.getInstance().getArticleCategory()%>">
                    <li <c:if test="${e.catename eq item.catename}">class="active"</c:if>><a href="<%=path%>/article/${item.code}">${item.catename}</a></li>
                </c:forEach>
            </ul>
        </div>
    </div>
    <div class="warp_right">
        <div class="content-card">
            <div class="article_content">
                <p class="article_message">${e.createtime} | 分类：${e.catename} | 浏览量：${e.hit}</p>
                <div class="article-body">${e.content}</div>
                <div class="previous" style="margin-top:32px;padding-top:24px;border-top:1px solid var(--color-border);">
                    上一篇：<c:choose><c:when test="${previous.id != 0}"><a href="<%=path%>/article/${previous.id}">${previous.title}</a></c:when><c:otherwise>没有了</c:otherwise></c:choose>
                </div>
                <div class="next">
                    下一篇：<c:choose><c:when test="${next.id != 0}"><a href="<%=path%>/article/${next.id}">${next.title}</a></c:when><c:otherwise>没有了</c:otherwise></c:choose>
                </div>
            </div>
        </div>
    </div>
</div>
<%@include file="/front/common/foot.jsp" %>
