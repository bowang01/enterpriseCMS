<%--
  Front-end common head & site guard
--%>
<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@ page isELIgnored="false" %>
<%@page import="com.enterprise.core.SystemManage" %>
<%@page import="com.enterprise.entity.SystemSetting" %>
<%@ page import="org.apache.commons.lang3.StringUtils" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%!
    public String resolveAsset(String contextPath, String imageRootPath, String url) {
        if (url == null || url.isEmpty()) {
            return "";
        }
        if (url.startsWith("http://") || url.startsWith("https://")) {
            return url;
        }
        if (url.startsWith("/")) {
            return contextPath + url;
        }
        if (StringUtils.isNotBlank(imageRootPath)) {
            return imageRootPath + (imageRootPath.endsWith("/") ? "" : "/") + url;
        }
        return contextPath + "/" + url;
    }
%>

<%
    String path = request.getContextPath();
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
    SystemSetting siteSetting = SystemManage.getInstance().getSystemSetting();
    String imageRootPath = siteSetting != null ? siteSetting.getImageRootPath() : "";
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="description" content="<%=siteSetting != null ? siteSetting.getDescription() : ""%>"/>
    <meta name="keywords" content="<%=siteSetting != null ? siteSetting.getKeywords() : ""%>"/>
    <title><%=siteSetting != null ? siteSetting.getTitle() : "Enterprise"%></title>
    <link rel="shortcut icon" type="image/x-icon"
          href="<%=resolveAsset(path, imageRootPath, siteSetting != null ? siteSetting.getFavicon() : "")%>">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%=path%>/resource/css/front-modern.css">
    <link rel="stylesheet" href="<%=path%>/resource/swiper/css/swiper.min.css">
    <script type="text/javascript" src="<%=path%>/resource/js/jquery-1.9.1.min.js"></script>
    <script type="text/javascript" src="<%=path%>/resource/swiper/js/swiper.min.js"></script>
    <script type="text/javascript" src="<%=path%>/resource/js/front-modern.js" defer></script>
</head>

<%
    if (siteSetting != null && StringUtils.isNotBlank(siteSetting.getIsopen())
            && !Boolean.valueOf(siteSetting.getIsopen())) {
%>
    <%@include file="/front/common/close.jsp" %>
<%
        return;
    }
%>
