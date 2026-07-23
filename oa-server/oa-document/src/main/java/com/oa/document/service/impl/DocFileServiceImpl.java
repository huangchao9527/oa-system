package com.oa.document.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.document.entity.DocFile;
import com.oa.document.mapper.DocFileMapper;
import com.oa.document.service.DocFileService;
import org.springframework.stereotype.Service;

@Service
public class DocFileServiceImpl extends ServiceImpl<DocFileMapper, DocFile> implements DocFileService {
}
