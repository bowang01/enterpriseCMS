<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@include file="/front/common/common.jsp" %>
<body>
<%@include file="/front/common/navigation.jsp" %>
<%@include file="/front/common/indexSlide.jsp" %>

<section class="section">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Our Services</span>
            <h2>专业服务领域</h2>
            <p>以客户需求为核心，提供全方位、高品质的专业服务方案</p>
        </div>
        <div class="feature-grid">
            <div class="feature-card">
                <div class="icon">&#9733;</div>
                <h3>服务领域</h3>
                <p>别墅装修、校区装修等多领域专业设计与施工服务</p>
                <a class="link-arrow" href="<%=path%>/service">查看详情 &rarr;</a>
            </div>
            <div class="feature-card">
                <div class="icon">&#9998;</div>
                <h3>新闻动态</h3>
                <p>了解公司最新动态与行业资讯，掌握前沿趋势</p>
                <a class="link-arrow" href="<%=path%>/article">查看详情 &rarr;</a>
            </div>
            <div class="feature-card">
                <div class="icon">&#9829;</div>
                <h3>关于我们</h3>
                <p>多年行业经验，诚信可靠，用心服务每一位客户</p>
                <a class="link-arrow" href="<%=path%>/about">查看详情 &rarr;</a>
            </div>
        </div>
    </div>
</section>

<section class="section section-alt">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Services</span>
            <h2>我们的服务项目</h2>
        </div>
        <div class="services-grid">
            <c:forEach var="item" items="<%=SystemManage.getInstance().getService()%>" varStatus="st">
                <div class="service-card">
                    <span class="service-card-num">0${st.count}</span>
                    <div class="service-card-body">
                        <h3>${item.title}</h3>
                        <p>专业${item.title}服务，品质保障，值得信赖</p>
                        <a class="btn-primary" href="<%=path%>/service/${item.id}">了解详情</a>
                    </div>
                </div>
            </c:forEach>
            <% if (SystemManage.getInstance().getService() == null || SystemManage.getInstance().getService().isEmpty()) { %>
                <div class="service-card">
                    <span class="service-card-num">01</span>
                    <div class="service-card-body">
                        <h3>专业设计</h3>
                        <p>提供个性化设计方案，满足您的独特需求</p>
                        <a class="btn-primary" href="<%=path%>/service">了解详情</a>
                    </div>
                </div>
            <% } %>
        </div>
    </div>
</section>

<section class="section">
    <div class="container about-split">
        <div class="about-visual" style="background-image:url('<%=resolveAsset(path, imageRootPath, siteSetting != null ? siteSetting.getLogo() : "")%>');"></div>
        <div class="about-text">
            <span class="section-eyebrow">About Us</span>
            <h2>关于我们</h2>
            <p>我们致力于为客户提供专业、可靠、高品质的服务，以诚信为本，以品质为先，用心打造每一处细节。</p>
            <a class="btn-primary" href="<%=path%>/about">更多关于我们</a>
        </div>
    </div>
</section>

<section class="section section-alt">
    <div class="container">
        <div class="section-header">
            <span class="section-eyebrow">Why Choose Us</span>
            <h2>我们的优势</h2>
        </div>
        <div class="benefits-grid">
            <div class="benefit-item">
                <h4>诚信可靠</h4>
                <p>秉承诚信经营理念，公开透明，无隐藏条款，让您放心托付。</p>
            </div>
            <div class="benefit-item">
                <h4>专业团队</h4>
                <p>经验丰富的设计与施工团队，全程跟进，保障项目高品质交付。</p>
            </div>
            <div class="benefit-item">
                <h4>贴心服务</h4>
                <p>一对一专属服务，快速响应需求，提供省心省力的一站式体验。</p>
            </div>
            <div class="benefit-item">
                <h4>品质保障</h4>
                <p>严格质量管控体系，选用优质材料，确保每一处细节精益求精。</p>
            </div>
            <div class="benefit-item">
                <h4>价格透明</h4>
                <p>报价清晰明确，合同约定固定价格，无隐形消费，预算可控。</p>
            </div>
            <div class="benefit-item">
                <h4>售后无忧</h4>
                <p>完善售后保障机制，长期维护支持，让您无后顾之忧。</p>
            </div>
        </div>
    </div>
</section>

<section class="cta-band">
    <h2>准备好开始了吗？</h2>
    <p>立即联系我们，获取免费咨询与专业方案</p>
    <a class="btn-outline" href="<%=path%>/message">在线留言</a>
</section>

<%@include file="/front/common/foot.jsp" %>
