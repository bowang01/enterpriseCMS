package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import com.enterprise.dao.ServersManage;
import com.enterprise.entity.Contact;
import com.enterprise.service.ContactService;
import com.enterprise.dao.ContactDao;
import org.springframework.stereotype.Service;


/**
 * Created by Cesiumai on 2016/7/8.
 */
@Service("contactService")
public class ContactServiceImpl extends ServersManage<Contact,ContactDao> implements ContactService{
    @Override
    @Autowired @Qualifier("contactDao")
    public void setDao(ContactDao dao) {
        this.dao=dao;
    }
}
