<%@ page import="com.enterprise.entity.Service" %>
<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@include file="/front/common/common.jsp" %>
<body>
<%@include file="/front/common/navigation.jsp" %>
<div class="page-hero">
    <h1>服务领域</h1>
    <div class="breadcrumb-modern"><a href="<%=path%>/index">首页</a> / 服务领域</div>
</div>
<div class="warp_main">
    <div class="warp_left">
        <div class="warp_left_box">
            <h3>服务领域</h3>
            <ul>
                <c:forEach var="item" items="<%=SystemManage.getInstance().getService()%>">
                    <li <c:if test="${!empty id && id eq item.id}">class="active"</c:if>><a href="<%=path%>/service/${item.id}">${item.title}</a></li>
                </c:forEach>
            </ul>
        </div>
    </div>
    <div class="warp_right">
        <div class="content-card">
            <div class="article_content">
                <%
                    String id = (String) request.getAttribute("id");
                    for (Service ac : SystemManage.getInstance().getService()) {
                        if (id != null && (String.valueOf(ac.getId())).equals(id)) {
                %>
                <%=ac.getContentHtml()%>
                <%
                            break;
                        } else if (id == null || id.isEmpty()) {
                %>
                <%=ac.getContentHtml()%>
                <%          break;
                        }
                    }
                %>
            </div>
        </div>
    </div>
</div>
<%@include file="/front/common/foot.jsp" %>
