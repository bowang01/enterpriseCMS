package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import com.enterprise.dao.ServersManage;
import com.enterprise.entity.About;
import com.enterprise.service.AboutService;
import com.enterprise.dao.AboutDao;
import org.springframework.stereotype.Service;


/**
 * Created by Cesiumai on 2016/7/8.
 */
@Service("aboutService")
public class AboutServiceImpl extends ServersManage<About,AboutDao> implements AboutService{
    @Override
    @Autowired @Qualifier("aboutDao")
    public void setDao(AboutDao dao) {
        this.dao=dao;
    }
}
