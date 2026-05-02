package com.yb.dao;

import com.yb.entity.WeixiushenqingEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.WeixiushenqingVO;
import com.yb.entity.view.WeixiushenqingView;


/**
 * 维修申请
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface WeixiushenqingDao extends BaseMapper<WeixiushenqingEntity> {
	
	List<WeixiushenqingVO> selectListVO(@Param("ew") QueryWrapper<WeixiushenqingEntity> wrapper);
	
	WeixiushenqingVO selectVO(@Param("ew") QueryWrapper<WeixiushenqingEntity> wrapper);
	
	List<WeixiushenqingView> selectListView(@Param("ew") QueryWrapper<WeixiushenqingEntity> wrapper);

	List<WeixiushenqingView> selectListView(Page page,@Param("ew") QueryWrapper<WeixiushenqingEntity> wrapper);

	
	WeixiushenqingView selectView(@Param("ew") QueryWrapper<WeixiushenqingEntity> wrapper);
	

}
