<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%
    SystemSetting navSetting = SystemManage.getInstance().getSystemSetting();
    String logoUrl = resolveAsset(path, imageRootPath, navSetting != null ? navSetting.getLogo() : "");
    String siteTitle = navSetting != null ? navSetting.getName() : "Enterprise";
%>
<header class="site-header">
    <div class="container header-inner">
        <a class="site-logo" href="<%=path%>/index">
            <% if (StringUtils.isNotBlank(logoUrl)) { %>
            <img src="<%=logoUrl%>" alt="<%=siteTitle%>"/>
            <% } else { %>
            <strong style="font-size:1.35rem;color:var(--color-primary-light);"><%=siteTitle%></strong>
            <% } %>
        </a>
        <button class="nav-toggle" id="navToggle" type="button" aria-label="打开菜单">
            <span></span><span></span><span></span>
        </button>
        <nav class="site-nav" id="siteNav">
            <ul>
                <li><a href="<%=path%>/index">首页</a></li>
                <li><a href="<%=path%>/about">关于我们</a></li>
                <li><a href="<%=path%>/service">服务领域</a></li>
                <li><a href="<%=path%>/article">新闻动态</a></li>
                <li><a href="<%=path%>/recruitment">诚聘英才</a></li>
                <li><a href="<%=path%>/message">在线留言</a></li>
                <li><a href="<%=path%>/contact">联系我们</a></li>
            </ul>
        </nav>
        <a class="btn-primary header-cta" href="<%=path%>/message">立即咨询</a>
    </div>
</header>
