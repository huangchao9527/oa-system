package com.oa.document.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.document.entity.DocDirectory;
import com.oa.document.mapper.DocDirectoryMapper;
import com.oa.document.service.DocDirectoryService;
import org.springframework.stereotype.Service;

@Service
public class DocDirectoryServiceImpl extends ServiceImpl<DocDirectoryMapper, DocDirectory> implements DocDirectoryService {
}
