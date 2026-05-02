package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.ShangpinxinxiDao;
import com.yb.entity.ShangpinxinxiEntity;
import com.yb.service.ShangpinxinxiService;
import com.yb.entity.vo.ShangpinxinxiVO;
import com.yb.entity.view.ShangpinxinxiView;

@Service("shangpinxinxiService")
public class ShangpinxinxiServiceImpl extends ServiceImpl<ShangpinxinxiDao, ShangpinxinxiEntity> implements ShangpinxinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShangpinxinxiEntity> page = baseMapper.selectPage(new Query<ShangpinxinxiEntity>(params).getPage(),new QueryWrapper<ShangpinxinxiEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<ShangpinxinxiEntity> wrapper) {
        Page<ShangpinxinxiEntity> page = baseMapper.selectPage(new Query<ShangpinxinxiEntity>(params).getPage(),wrapper);
        Page<ShangpinxinxiView> pageVo = (Page<ShangpinxinxiView>)page.convert(ShangpinxinxiView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<ShangpinxinxiVO> selectListVO(QueryWrapper<ShangpinxinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ShangpinxinxiVO selectVO(QueryWrapper<ShangpinxinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ShangpinxinxiView> selectListView(QueryWrapper<ShangpinxinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShangpinxinxiView selectView(QueryWrapper<ShangpinxinxiEntity> wrapper) {
        ShangpinxinxiEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new ShangpinxinxiView(entity);
        } else {
            return null;
        }
	}


}
