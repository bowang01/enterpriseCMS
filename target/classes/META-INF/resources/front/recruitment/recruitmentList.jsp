<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@include file="/front/common/common.jsp" %>
<%@page import="java.util.Map" %>
<%@page import="java.util.LinkedHashMap" %>
<%
    Map<String,String> natures = new LinkedHashMap<String,String>();
    natures.put("0","全职");
    natures.put("1","兼职");
    Map<String,String> educations = new LinkedHashMap<String,String>();
    educations.put("0","不限");
    educations.put("1","高中");
    educations.put("2","专科");
    educations.put("3","本科");
    Map<String,String> experiences = new LinkedHashMap<String,String>();
    experiences.put("0","不限");
    for (int i = 1; i <= 10; i++) { experiences.put(String.valueOf(i), i + "年"); }
%>
<body>
<%@include file="/front/common/navigation.jsp" %>
<div class="page-hero">
    <h1>诚聘英才</h1>
    <div class="breadcrumb-modern"><a href="<%=path%>/index">首页</a> / 诚聘英才</div>
</div>
<div class="warp_main">
    <div class="warp_left">
        <div class="warp_left_box"><h3>诚聘英才</h3></div>
    </div>
    <div class="warp_right">
        <div class="content-card">
            <div class="article_content">
                <c:forEach var="item" items="<%=SystemManage.getInstance().getRecruitments()%>">
                    <div class="recruitmentList">
                        <p><span style="background-color:#2d6a4f;color:#fff;padding:4px 12px;border-radius:6px;font-size:16px;">${item.position}</span></p>
                        <p>工作性质：
                            <c:forEach var="n" items="<%=natures%>">
                                <c:if test="${item.nature eq n.key}">${n.value}</c:if>
                            </c:forEach>
                        </p>
                        <p>招聘人数：${item.number}人</p>
                        <p>学历要求：
                            <c:forEach var="e" items="<%=educations%>">
                                <c:if test="${item.education eq e.key}">${e.value} 及以上</c:if>
                            </c:forEach>
                        </p>
                        <p>工作经验：
                            <c:forEach var="x" items="<%=experiences%>">
                                <c:if test="${item.experience eq x.key}">${x.value} 及以上</c:if>
                            </c:forEach>
                        </p>
                        <p>职位要求：<br>${item.requirements}</p>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>
<%@include file="/front/common/foot.jsp" %>
