package com.enterprise.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;

import com.enterprise.entity.Messages;
import com.enterprise.service.MessageService;
import org.springframework.stereotype.Service;

import com.enterprise.dao.ServersManage;
import com.enterprise.dao.MessageDao;

@Service("messageService")
public class MessageServiceImpl extends ServersManage<Messages, MessageDao> implements MessageService {

	@Autowired @Qualifier("messageDao")
	@Override
	public void setDao(MessageDao dao) {
		this.dao = dao;
	}

}
