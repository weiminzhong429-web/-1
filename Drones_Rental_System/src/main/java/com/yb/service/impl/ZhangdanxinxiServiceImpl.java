package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.ZhangdanxinxiDao;
import com.yb.entity.ZhangdanxinxiEntity;
import com.yb.service.ZhangdanxinxiService;
import com.yb.entity.vo.ZhangdanxinxiVO;
import com.yb.entity.view.ZhangdanxinxiView;

@Service("zhangdanxinxiService")
public class ZhangdanxinxiServiceImpl extends ServiceImpl<ZhangdanxinxiDao, ZhangdanxinxiEntity> implements ZhangdanxinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ZhangdanxinxiEntity> page = baseMapper.selectPage(new Query<ZhangdanxinxiEntity>(params).getPage(),new QueryWrapper<ZhangdanxinxiEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<ZhangdanxinxiEntity> wrapper) {
        Page<ZhangdanxinxiEntity> page = baseMapper.selectPage(new Query<ZhangdanxinxiEntity>(params).getPage(),wrapper);
        Page<ZhangdanxinxiView> pageVo = (Page<ZhangdanxinxiView>)page.convert(ZhangdanxinxiView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<ZhangdanxinxiVO> selectListVO(QueryWrapper<ZhangdanxinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ZhangdanxinxiVO selectVO(QueryWrapper<ZhangdanxinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ZhangdanxinxiView> selectListView(QueryWrapper<ZhangdanxinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ZhangdanxinxiView selectView(QueryWrapper<ZhangdanxinxiEntity> wrapper) {
        ZhangdanxinxiEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new ZhangdanxinxiView(entity);
        } else {
            return null;
        }
	}


}
