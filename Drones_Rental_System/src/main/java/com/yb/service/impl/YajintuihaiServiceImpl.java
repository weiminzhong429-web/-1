package com.yb.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.yb.utils.PageUtils;
import com.yb.utils.Query;


import com.yb.dao.YajintuihaiDao;
import com.yb.entity.YajintuihaiEntity;
import com.yb.service.YajintuihaiService;
import com.yb.entity.vo.YajintuihaiVO;
import com.yb.entity.view.YajintuihaiView;

@Service("yajintuihaiService")
public class YajintuihaiServiceImpl extends ServiceImpl<YajintuihaiDao, YajintuihaiEntity> implements YajintuihaiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<YajintuihaiEntity> page = baseMapper.selectPage(new Query<YajintuihaiEntity>(params).getPage(),new QueryWrapper<YajintuihaiEntity>());
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, QueryWrapper<YajintuihaiEntity> wrapper) {
        Page<YajintuihaiEntity> page = baseMapper.selectPage(new Query<YajintuihaiEntity>(params).getPage(),wrapper);
        Page<YajintuihaiView> pageVo = (Page<YajintuihaiView>)page.convert(YajintuihaiView::new);
        return new PageUtils(pageVo);
 	}

    
    @Override
	public List<YajintuihaiVO> selectListVO(QueryWrapper<YajintuihaiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public YajintuihaiVO selectVO(QueryWrapper<YajintuihaiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<YajintuihaiView> selectListView(QueryWrapper<YajintuihaiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public YajintuihaiView selectView(QueryWrapper<YajintuihaiEntity> wrapper) {
        YajintuihaiEntity entity = baseMapper.selectOne(wrapper);
        if (null != entity) {
            return new YajintuihaiView(entity);
        } else {
            return null;
        }
	}


}
