package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.ForumreportDao;
import com.yb.entity.ForumreportEntity;
import com.yb.service.ForumreportService;
import com.yb.entity.vo.ForumreportVO;
import com.yb.entity.view.ForumreportView;

@Service("forumreportService")
public class ForumreportServiceImpl extends ServiceImpl<ForumreportDao, ForumreportEntity> implements ForumreportService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ForumreportEntity> page = baseMapper.selectPage(new Query<ForumreportEntity>(params).getPage(),new QueryWrapper<ForumreportEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<ForumreportEntity> wrapper) {
        Page<ForumreportEntity> page = baseMapper.selectPage(new Query<ForumreportEntity>(params).getPage(),wrapper);
        Page<ForumreportView> pageVo = (Page<ForumreportView>)page.convert(ForumreportView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<ForumreportVO> selectListVO(QueryWrapper<ForumreportEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ForumreportVO selectVO(QueryWrapper<ForumreportEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ForumreportView> selectListView(QueryWrapper<ForumreportEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ForumreportView selectView(QueryWrapper<ForumreportEntity> wrapper) {
        ForumreportEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new ForumreportView(entity);
        } else {
            return null;
        }
	}


}
