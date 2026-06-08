package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import com.enterprise.dao.ServersManage;
import com.enterprise.entity.Article;
import com.enterprise.service.ArticleService;
import com.enterprise.dao.ArticleDao;
import org.springframework.stereotype.Service;


/**
 * Created by Cesiumai on 2016/6/14.
 */
@Service("articleService")
public class ArticleServiceImpl extends ServersManage<Article,ArticleDao> implements ArticleService {

    @Override
    @Autowired @Qualifier("articleDao")
    public void setDao(ArticleDao dao) {
        this.dao = dao;
    }

    @Override
    public Article selectPrevious(int id) {
        return dao.selectPrevious(id);
    }

    @Override
    public Article selectNext(int id) {
        return dao.selectNext(id);
    }
}
