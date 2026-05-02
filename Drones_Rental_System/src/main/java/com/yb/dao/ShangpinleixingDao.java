package com.yb.dao;

import com.yb.entity.ShangpinleixingEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.ShangpinleixingVO;
import com.yb.entity.view.ShangpinleixingView;


/**
 * 商品类型
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface ShangpinleixingDao extends BaseMapper<ShangpinleixingEntity> {
	
	List<ShangpinleixingVO> selectListVO(@Param("ew") QueryWrapper<ShangpinleixingEntity> wrapper);
	
	ShangpinleixingVO selectVO(@Param("ew") QueryWrapper<ShangpinleixingEntity> wrapper);
	
	List<ShangpinleixingView> selectListView(@Param("ew") QueryWrapper<ShangpinleixingEntity> wrapper);

	List<ShangpinleixingView> selectListView(Page page,@Param("ew") QueryWrapper<ShangpinleixingEntity> wrapper);

	
	ShangpinleixingView selectView(@Param("ew") QueryWrapper<ShangpinleixingEntity> wrapper);
	

}
