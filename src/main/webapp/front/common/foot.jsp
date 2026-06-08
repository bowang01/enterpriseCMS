<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%
    SystemSetting footSetting = SystemManage.getInstance().getSystemSetting();
    String footName = footSetting != null ? footSetting.getName() : "Enterprise";
    String footTitle = footSetting != null ? footSetting.getTitle() : "";
    String footIcp = footSetting != null ? footSetting.getIcp() : "";
    String footTel = footSetting != null ? footSetting.getTel() : "";
    String footEmail = footSetting != null ? footSetting.getEmail() : "";
    String footAddress = footSetting != null ? footSetting.getAddress() : "";
%>
<footer class="site-footer foot">
    <div class="container footer-main">
        <div class="footer-brand">
            <div class="footer-logo"><%=footName%></div>
            <p><%=footSetting != null ? footSetting.getDescription() : ""%></p>
        </div>
        <div class="footer-col">
            <h4>快速链接</h4>
            <ul>
                <li><a href="<%=path%>/index">首页</a></li>
                <li><a href="<%=path%>/about">关于我们</a></li>
                <li><a href="<%=path%>/service">服务领域</a></li>
                <li><a href="<%=path%>/article">新闻动态</a></li>
                <li><a href="<%=path%>/contact">联系我们</a></li>
            </ul>
        </div>
        <div class="footer-col footer-contact">
            <h4>联系方式</h4>
            <% if (StringUtils.isNotBlank(footTel)) { %><p>&#9742; <%=footTel%></p><% } %>
            <% if (StringUtils.isNotBlank(footEmail)) { %><p>&#9993; <%=footEmail%></p><% } %>
            <% if (StringUtils.isNotBlank(footAddress)) { %><p>&#128205; <%=footAddress%></p><% } %>
        </div>
    </div>
    <div class="footer-links-bar">
        <div class="container">
            <ul>
                <li>友情链接：</li>
                <c:forEach var="item" items="<%=SystemManage.getInstance().getFriendLinks()%>">
                    <li><a href="${item.url}" target="${item.target}">${item.name}</a></li>
                </c:forEach>
            </ul>
        </div>
    </div>
    <div class="footer-bottom foot_bottom">
        <p>&copy; <%=java.time.Year.now().getValue()%> <%=footTitle%> <%=footIcp%></p>
    </div>
</footer>
</body>
</html>
