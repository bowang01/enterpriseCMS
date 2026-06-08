package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;

import com.enterprise.entity.Systemlog;
import org.springframework.stereotype.Service;

import com.enterprise.dao.ServersManage;
import com.enterprise.service.SystemlogService;
import com.enterprise.dao.SystemlogDao;
@Service("systemlogService")
public class SystemlogServiceImpl extends ServersManage<Systemlog, SystemlogDao> implements SystemlogService{

	@Override
	@Autowired @Qualifier("systemlogDao")
	public void setDao(SystemlogDao dao) {
		this.dao = dao;
	}

	@Override
	public Systemlog selectFirstOne(String account) {
		return dao.selectFirstOne(account);
	}
	

}
