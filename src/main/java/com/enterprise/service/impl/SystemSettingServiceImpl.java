package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;

import com.enterprise.entity.SystemSetting;
import org.springframework.stereotype.Service;

import com.enterprise.dao.ServersManage;
import com.enterprise.service.SystemSettingService;
import com.enterprise.dao.SystemSettingDao;
@Service("systemSettingService")
public class SystemSettingServiceImpl extends ServersManage<SystemSetting, SystemSettingDao> implements SystemSettingService{

	@Override
	@Autowired @Qualifier("systemSettingDao")
	public void setDao(SystemSettingDao dao) {
		this.dao = dao;
	}


	@Override
	public String selectVersion() {
		return dao.selectVersion();
	}
}
