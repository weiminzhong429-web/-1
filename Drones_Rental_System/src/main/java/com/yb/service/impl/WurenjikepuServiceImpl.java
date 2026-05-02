package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.WurenjikepuDao;
import com.yb.entity.WurenjikepuEntity;
import com.yb.service.WurenjikepuService;
import com.yb.entity.vo.WurenjikepuVO;
import com.yb.entity.view.WurenjikepuView;

@Service("wurenjikepuService")
public class WurenjikepuServiceImpl extends ServiceImpl<WurenjikepuDao, WurenjikepuEntity> implements WurenjikepuService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WurenjikepuEntity> page = baseMapper.selectPage(new Query<WurenjikepuEntity>(params).getPage(),new QueryWrapper<WurenjikepuEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<WurenjikepuEntity> wrapper) {
        Page<WurenjikepuEntity> page = baseMapper.selectPage(new Query<WurenjikepuEntity>(params).getPage(),wrapper);
        Page<WurenjikepuView> pageVo = (Page<WurenjikepuView>)page.convert(WurenjikepuView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<WurenjikepuVO> selectListVO(QueryWrapper<WurenjikepuEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WurenjikepuVO selectVO(QueryWrapper<WurenjikepuEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WurenjikepuView> selectListView(QueryWrapper<WurenjikepuEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WurenjikepuView selectView(QueryWrapper<WurenjikepuEntity> wrapper) {
        WurenjikepuEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new WurenjikepuView(entity);
        } else {
            return null;
        }
	}


}
