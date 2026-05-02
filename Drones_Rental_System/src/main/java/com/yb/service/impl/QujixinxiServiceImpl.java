package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.QujixinxiDao;
import com.yb.entity.QujixinxiEntity;
import com.yb.service.QujixinxiService;
import com.yb.entity.vo.QujixinxiVO;
import com.yb.entity.view.QujixinxiView;

@Service("qujixinxiService")
public class QujixinxiServiceImpl extends ServiceImpl<QujixinxiDao, QujixinxiEntity> implements QujixinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<QujixinxiEntity> page = baseMapper.selectPage(new Query<QujixinxiEntity>(params).getPage(),new QueryWrapper<QujixinxiEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<QujixinxiEntity> wrapper) {
        Page<QujixinxiEntity> page = baseMapper.selectPage(new Query<QujixinxiEntity>(params).getPage(),wrapper);
        Page<QujixinxiView> pageVo = (Page<QujixinxiView>)page.convert(QujixinxiView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<QujixinxiVO> selectListVO(QueryWrapper<QujixinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public QujixinxiVO selectVO(QueryWrapper<QujixinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<QujixinxiView> selectListView(QueryWrapper<QujixinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public QujixinxiView selectView(QueryWrapper<QujixinxiEntity> wrapper) {
        QujixinxiEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new QujixinxiView(entity);
        } else {
            return null;
        }
	}


}
