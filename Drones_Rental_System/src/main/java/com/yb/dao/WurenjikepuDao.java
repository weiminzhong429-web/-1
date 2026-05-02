package com.yb.dao;

import com.yb.entity.WurenjikepuEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.WurenjikepuVO;
import com.yb.entity.view.WurenjikepuView;


/**
 * 无人机科普
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface WurenjikepuDao extends BaseMapper<WurenjikepuEntity> {
	
	List<WurenjikepuVO> selectListVO(@Param("ew") QueryWrapper<WurenjikepuEntity> wrapper);
	
	WurenjikepuVO selectVO(@Param("ew") QueryWrapper<WurenjikepuEntity> wrapper);
	
	List<WurenjikepuView> selectListView(@Param("ew") QueryWrapper<WurenjikepuEntity> wrapper);

	List<WurenjikepuView> selectListView(Page page,@Param("ew") QueryWrapper<WurenjikepuEntity> wrapper);

	
	WurenjikepuView selectView(@Param("ew") QueryWrapper<WurenjikepuEntity> wrapper);
	

}
