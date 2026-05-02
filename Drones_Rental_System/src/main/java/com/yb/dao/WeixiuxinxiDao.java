package com.yb.dao;

import com.yb.entity.WeixiuxinxiEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.WeixiuxinxiVO;
import com.yb.entity.view.WeixiuxinxiView;


/**
 * 维修信息
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface WeixiuxinxiDao extends BaseMapper<WeixiuxinxiEntity> {
	
	List<WeixiuxinxiVO> selectListVO(@Param("ew") QueryWrapper<WeixiuxinxiEntity> wrapper);
	
	WeixiuxinxiVO selectVO(@Param("ew") QueryWrapper<WeixiuxinxiEntity> wrapper);
	
	List<WeixiuxinxiView> selectListView(@Param("ew") QueryWrapper<WeixiuxinxiEntity> wrapper);

	List<WeixiuxinxiView> selectListView(Page page,@Param("ew") QueryWrapper<WeixiuxinxiEntity> wrapper);

	
	WeixiuxinxiView selectView(@Param("ew") QueryWrapper<WeixiuxinxiEntity> wrapper);
	

}
