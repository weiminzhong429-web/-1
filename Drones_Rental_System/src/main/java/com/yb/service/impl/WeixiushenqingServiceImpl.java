package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.WeixiushenqingDao;
import com.yb.entity.WeixiushenqingEntity;
import com.yb.service.WeixiushenqingService;
import com.yb.entity.vo.WeixiushenqingVO;
import com.yb.entity.view.WeixiushenqingView;

@Service("weixiushenqingService")
public class WeixiushenqingServiceImpl extends ServiceImpl<WeixiushenqingDao, WeixiushenqingEntity> implements WeixiushenqingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WeixiushenqingEntity> page = baseMapper.selectPage(new Query<WeixiushenqingEntity>(params).getPage(),new QueryWrapper<WeixiushenqingEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<WeixiushenqingEntity> wrapper) {
        Page<WeixiushenqingEntity> page = baseMapper.selectPage(new Query<WeixiushenqingEntity>(params).getPage(),wrapper);
        Page<WeixiushenqingView> pageVo = (Page<WeixiushenqingView>)page.convert(WeixiushenqingView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<WeixiushenqingVO> selectListVO(QueryWrapper<WeixiushenqingEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WeixiushenqingVO selectVO(QueryWrapper<WeixiushenqingEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WeixiushenqingView> selectListView(QueryWrapper<WeixiushenqingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WeixiushenqingView selectView(QueryWrapper<WeixiushenqingEntity> wrapper) {
        WeixiushenqingEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new WeixiushenqingView(entity);
        } else {
            return null;
        }
	}


}
