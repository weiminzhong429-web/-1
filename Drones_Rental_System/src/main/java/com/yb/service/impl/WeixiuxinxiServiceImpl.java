package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.WeixiuxinxiDao;
import com.yb.entity.WeixiuxinxiEntity;
import com.yb.service.WeixiuxinxiService;
import com.yb.entity.vo.WeixiuxinxiVO;
import com.yb.entity.view.WeixiuxinxiView;

@Service("weixiuxinxiService")
public class WeixiuxinxiServiceImpl extends ServiceImpl<WeixiuxinxiDao, WeixiuxinxiEntity> implements WeixiuxinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WeixiuxinxiEntity> page = baseMapper.selectPage(new Query<WeixiuxinxiEntity>(params).getPage(),new QueryWrapper<WeixiuxinxiEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<WeixiuxinxiEntity> wrapper) {
        Page<WeixiuxinxiEntity> page = baseMapper.selectPage(new Query<WeixiuxinxiEntity>(params).getPage(),wrapper);
        Page<WeixiuxinxiView> pageVo = (Page<WeixiuxinxiView>)page.convert(WeixiuxinxiView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<WeixiuxinxiVO> selectListVO(QueryWrapper<WeixiuxinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WeixiuxinxiVO selectVO(QueryWrapper<WeixiuxinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WeixiuxinxiView> selectListView(QueryWrapper<WeixiuxinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WeixiuxinxiView selectView(QueryWrapper<WeixiuxinxiEntity> wrapper) {
        WeixiuxinxiEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new WeixiuxinxiView(entity);
        } else {
            return null;
        }
	}


}
