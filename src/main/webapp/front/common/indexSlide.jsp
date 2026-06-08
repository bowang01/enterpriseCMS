<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.enterprise.entity.IndexImg" %>
<%@ page import="java.util.List" %>
<%
    SystemSetting slideSetting = SystemManage.getInstance().getSystemSetting();
    String heroTitle = slideSetting != null ? slideSetting.getName() : "专业企业服务";
    String heroDesc = slideSetting != null ? slideSetting.getDescription() : "为您提供优质、可靠、专业的解决方案";
    List<IndexImg> indexImgs = SystemManage.getInstance().getIndexImgs();
    boolean hasSlides = indexImgs != null && !indexImgs.isEmpty();
%>
<section class="hero-section" id="index-banner">
    <div class="swiper-container">
        <div class="swiper-wrapper">
            <% if (hasSlides) {
                for (IndexImg img : indexImgs) { %>
            <div class="swiper-slide" style="background-image:url('<%=resolveAsset(path, imageRootPath, img.getPictureUrl())%>');"></div>
            <%      }
               } else { %>
            <div class="swiper-slide" style="background-image:url('<%=path%>/resource/images/banner.jpg');"></div>
            <% } %>
        </div>
        <div class="swiper-pagination"></div>
        <div class="swiper-button-next"></div>
        <div class="swiper-button-prev"></div>
    </div>
    <div class="hero-content">
        <span class="hero-eyebrow">Welcome</span>
        <h1><%=heroTitle%></h1>
        <p><%=heroDesc%></p>
        <div class="hero-actions">
            <a class="btn-primary" href="<%=path%>/contact">联系我们</a>
            <a class="btn-outline" href="<%=path%>/about">了解更多</a>
        </div>
    </div>
</section>
<script>
    $().ready(function () {
        new Swiper('.hero-section .swiper-container', {
            pagination: '.hero-section .swiper-pagination',
            nextButton: '.hero-section .swiper-button-next',
            prevButton: '.hero-section .swiper-button-prev',
            autoplay: 5000,
            autoplayDisableOnInteraction: false,
            loop: true,
            paginationClickable: true
        });
    });
</script>
