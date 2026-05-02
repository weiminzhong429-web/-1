package com.yb.dao;

import com.yb.entity.HaijixinxiEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.HaijixinxiVO;
import com.yb.entity.view.HaijixinxiView;


/**
 * 还机信息
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface HaijixinxiDao extends BaseMapper<HaijixinxiEntity> {
	
	List<HaijixinxiVO> selectListVO(@Param("ew") QueryWrapper<HaijixinxiEntity> wrapper);
	
	HaijixinxiVO selectVO(@Param("ew") QueryWrapper<HaijixinxiEntity> wrapper);
	
	List<HaijixinxiView> selectListView(@Param("ew") QueryWrapper<HaijixinxiEntity> wrapper);

	List<HaijixinxiView> selectListView(Page page,@Param("ew") QueryWrapper<HaijixinxiEntity> wrapper);

	
	HaijixinxiView selectView(@Param("ew") QueryWrapper<HaijixinxiEntity> wrapper);
	

}
