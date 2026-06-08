package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import com.enterprise.dao.ArticleCategoryDao;
import com.enterprise.dao.ServersManage;
import com.enterprise.entity.ArticleCategory;
import com.enterprise.service.ArticleCategoryService;
import org.springframework.stereotype.Service;


/**
 * Created by Cesiumai on 2016/6/14.
 */
@Service("articleCategoryService")
public class ArticleCategoryServiceImpl extends ServersManage<ArticleCategory,ArticleCategoryDao> implements ArticleCategoryService {
    @Override
    @Autowired @Qualifier("articleCategoryDao")
    public void setDao(ArticleCategoryDao dao) {
        this.dao = dao;
    }
}