package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.ZulinshenqingDao;
import com.yb.entity.ZulinshenqingEntity;
import com.yb.service.ZulinshenqingService;
import com.yb.entity.vo.ZulinshenqingVO;
import com.yb.entity.view.ZulinshenqingView;

@Service("zulinshenqingService")
public class ZulinshenqingServiceImpl extends ServiceImpl<ZulinshenqingDao, ZulinshenqingEntity> implements ZulinshenqingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ZulinshenqingEntity> page = baseMapper.selectPage(new Query<ZulinshenqingEntity>(params).getPage(),new QueryWrapper<ZulinshenqingEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<ZulinshenqingEntity> wrapper) {
        Page<ZulinshenqingEntity> page = baseMapper.selectPage(new Query<ZulinshenqingEntity>(params).getPage(),wrapper);
        Page<ZulinshenqingView> pageVo = (Page<ZulinshenqingView>)page.convert(ZulinshenqingView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<ZulinshenqingVO> selectListVO(QueryWrapper<ZulinshenqingEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ZulinshenqingVO selectVO(QueryWrapper<ZulinshenqingEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ZulinshenqingView> selectListView(QueryWrapper<ZulinshenqingEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ZulinshenqingView selectView(QueryWrapper<ZulinshenqingEntity> wrapper) {
        ZulinshenqingEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new ZulinshenqingView(entity);
        } else {
            return null;
        }
	}


}
