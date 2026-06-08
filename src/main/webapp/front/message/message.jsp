<%@ page language="java" contentType="text/html; UTF-8" pageEncoding="UTF-8" %>
<%@include file="/front/common/common.jsp" %>
<link rel="stylesheet" href="<%=path%>/resource/validator/jquery.validator.css">
<script type="text/javascript" src="<%=path%>/resource/validator/jquery.validator.min.js"></script>
<script type="text/javascript" src="<%=path%>/resource/validator/local/zh-CN.js"></script>
<style>
    .leaveSuccess {
        display: none;
        background: #fff;
        border-radius: 12px;
        width: 240px;
        padding: 24px;
        font-size: 16px;
        text-align: center;
        position: fixed;
        top: 40%;
        left: 50%;
        transform: translateX(-50%);
        box-shadow: var(--shadow-lg);
        z-index: 9999;
    }
    .form-grid label { display: block; margin-bottom: 6px; font-weight: 500; color: var(--color-text); }
    .form-grid .field { margin-bottom: 20px; }
    .form-grid .message_input { width: 100%; max-width: 400px; float: none; }
    .form-grid .message_textarea { width: 100%; max-width: 560px; }
</style>
<body>
<%@include file="/front/common/navigation.jsp" %>
<div class="page-hero">
    <h1>在线留言</h1>
    <div class="breadcrumb-modern"><a href="<%=path%>/index">首页</a> / 在线留言</div>
</div>
<div class="warp_main">
    <div class="warp_left">
        <div class="warp_left_box"><h3>在线留言</h3></div>
    </div>
    <div class="warp_right">
        <div class="content-card">
            <div class="article_content form-grid">
                <form id="messageForm" method="post" onsubmit="return leaveMessage();">
                    <div class="field">
                        <label for="title">标题</label>
                        <input type="text" class="message_input" name="title" id="title" data-rule="标题:required;length[1~20];">
                    </div>
                    <div class="field">
                        <label for="name">姓名</label>
                        <input type="text" class="message_input" name="name" id="name" data-rule="姓名:required;">
                    </div>
                    <div class="field">
                        <label>性别</label>
                        <label style="font-weight:400;margin-right:16px;"><input type="radio" name="gender" value="m" checked="checked"> 男士</label>
                        <label style="font-weight:400;"><input type="radio" name="gender" value="f"> 女士</label>
                    </div>
                    <div class="field">
                        <label for="tel">联系电话</label>
                        <input type="text" class="message_input" name="tel" id="tel" data-rule="联系电话:required;mobile;">
                    </div>
                    <div class="field">
                        <label for="email">Email</label>
                        <input type="text" class="message_input" name="email" id="email" data-rule="邮件:required;email;">
                    </div>
                    <div class="field">
                        <label for="content">内容</label>
                        <textarea rows="5" class="message_textarea" name="content" id="content" data-rule="内容:required;length[1~300];"></textarea>
                    </div>
                    <div class="field">
                        <label for="vcode">验证码</label>
                        <div style="display:flex;align-items:center;gap:12px;flex-wrap:wrap;">
                            <input type="text" class="message_input" name="vcode" id="vcode" data-rule="验证码:required;" style="width:120px;max-width:120px;">
                            <img src="<%=path%>/getVerificationCode.do" style="height:36px;cursor:pointer;border-radius:6px;" id="codes" onclick="reloadImg();" alt="验证码"/>
                        </div>
                    </div>
                    <div class="field">
                        <input type="submit" class="message_sum" value="提交留言">
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<div class="leaveSuccess">
    <img src="<%=path%>/resource/images/ok.png" style="width:30px;vertical-align:middle;margin-top:-3px;" alt=""> 留言成功!
</div>
<script>
    function leaveMessage(){
        var _url = "<%=path%>/message/leaveMessage";
        if ($("#title").val() != '' && $("#name").val() != '' && $("#tel").val() != '' && $("#email").val() != '' && $("#content").val() != '') {
            $.ajax({
                type: 'POST',
                url: _url,
                data: $('#messageForm').serialize(),
                dataType: "html",
                success: function (data) {
                    $('#messageForm')[0].reset();
                    if (data == "ok") {
                        $(".leaveSuccess").fadeIn("fast");
                        setTimeout(function () { $(".leaveSuccess").fadeOut("fast"); }, 3000);
                    }
                }
            });
        }
        return false;
    }
    function reloadImg() {
        document.getElementById("codes").src = "<%=path%>/getVerificationCode?radom=" + Math.random();
        $("#vcode").focus();
    }
</script>
<%@include file="/front/common/foot.jsp" %>
