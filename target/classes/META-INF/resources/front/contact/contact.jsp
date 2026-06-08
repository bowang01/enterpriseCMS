<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@include file="/front/common/common.jsp" %>
<body>
<%@include file="/front/common/navigation.jsp" %>
<div class="page-hero">
    <h1>联系我们</h1>
    <div class="breadcrumb-modern"><a href="<%=path%>/index">首页</a> / 联系我们</div>
</div>
<div class="warp_main">
    <div class="warp_left">
        <div class="warp_left_box">
            <h3>联系我们</h3>
        </div>
    </div>
    <div class="warp_right">
        <div class="content-card">
            <div class="article_content">
                <c:forEach var="item" items="<%=SystemManage.getInstance().getContact()%>">
                    ${item.contentHtml}
                </c:forEach>
            </div>
        </div>
    </div>
</div>
<%@include file="/front/common/foot.jsp" %>
