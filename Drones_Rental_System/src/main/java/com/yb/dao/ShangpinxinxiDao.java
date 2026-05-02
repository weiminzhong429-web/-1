package com.yb.dao;

import com.yb.entity.ShangpinxinxiEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.ShangpinxinxiVO;
import com.yb.entity.view.ShangpinxinxiView;


/**
 * 商品信息
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface ShangpinxinxiDao extends BaseMapper<ShangpinxinxiEntity> {
	
	List<ShangpinxinxiVO> selectListVO(@Param("ew") QueryWrapper<ShangpinxinxiEntity> wrapper);
	
	ShangpinxinxiVO selectVO(@Param("ew") QueryWrapper<ShangpinxinxiEntity> wrapper);
	
	List<ShangpinxinxiView> selectListView(@Param("ew") QueryWrapper<ShangpinxinxiEntity> wrapper);

	List<ShangpinxinxiView> selectListView(Page page,@Param("ew") QueryWrapper<ShangpinxinxiEntity> wrapper);

	
	ShangpinxinxiView selectView(@Param("ew") QueryWrapper<ShangpinxinxiEntity> wrapper);
	

}
