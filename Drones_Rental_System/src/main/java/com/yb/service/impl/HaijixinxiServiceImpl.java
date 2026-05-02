package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.HaijixinxiDao;
import com.yb.entity.HaijixinxiEntity;
import com.yb.service.HaijixinxiService;
import com.yb.entity.vo.HaijixinxiVO;
import com.yb.entity.view.HaijixinxiView;

@Service("haijixinxiService")
public class HaijixinxiServiceImpl extends ServiceImpl<HaijixinxiDao, HaijixinxiEntity> implements HaijixinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<HaijixinxiEntity> page = baseMapper.selectPage(new Query<HaijixinxiEntity>(params).getPage(),new QueryWrapper<HaijixinxiEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<HaijixinxiEntity> wrapper) {
        Page<HaijixinxiEntity> page = baseMapper.selectPage(new Query<HaijixinxiEntity>(params).getPage(),wrapper);
        Page<HaijixinxiView> pageVo = (Page<HaijixinxiView>)page.convert(HaijixinxiView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<HaijixinxiVO> selectListVO(QueryWrapper<HaijixinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public HaijixinxiVO selectVO(QueryWrapper<HaijixinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<HaijixinxiView> selectListView(QueryWrapper<HaijixinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public HaijixinxiView selectView(QueryWrapper<HaijixinxiEntity> wrapper) {
        HaijixinxiEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new HaijixinxiView(entity);
        } else {
            return null;
        }
	}


}
