package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import com.enterprise.dao.ServersManage;
import com.enterprise.entity.IndexImg;
import com.enterprise.service.IndexImgService;
import com.enterprise.dao.IndexImgDao;
import org.springframework.stereotype.Service;


/**
 * Created by Cesiumai on 2016/5/27.
 */
@Service("indexImgService")
public class IndexImgServiceImpl extends ServersManage<IndexImg,IndexImgDao> implements IndexImgService {
    @Override
    @Autowired @Qualifier("indexImgDao")
    public void setDao(IndexImgDao dao) {
        this.dao = dao;
    }
}
