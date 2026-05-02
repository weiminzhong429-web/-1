package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.ShangpinleixingDao;
import com.yb.entity.ShangpinleixingEntity;
import com.yb.service.ShangpinleixingService;
import com.yb.entity.vo.ShangpinleixingVO;
import com.yb.entity.view.ShangpinleixingView;

@Service("shangpinleixingService")
public class ShangpinleixingServiceImpl extends ServiceImpl<ShangpinleixingDao, ShangpinleixingEntity> implements ShangpinleixingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShangpinleixingEntity> page = baseMapper.selectPage(new Query<ShangpinleixingEntity>(params).getPage(),new QueryWrapper<ShangpinleixingEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<ShangpinleixingEntity> wrapper) {
        Page<ShangpinleixingEntity> page = baseMapper.selectPage(new Query<ShangpinleixingEntity>(params).getPage(),wrapper);
        Page<ShangpinleixingView> pageVo = (Page<ShangpinleixingView>)page.convert(ShangpinleixingView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<ShangpinleixingVO> selectListVO(QueryWrapper<ShangpinleixingEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ShangpinleixingVO selectVO(QueryWrapper<ShangpinleixingEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ShangpinleixingView> selectListView(QueryWrapper<ShangpinleixingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShangpinleixingView selectView(QueryWrapper<ShangpinleixingEntity> wrapper) {
        ShangpinleixingEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new ShangpinleixingView(entity);
        } else {
            return null;
        }
	}


}
