package com.yb.dao;

import com.yb.entity.QujixinxiEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.QujixinxiVO;
import com.yb.entity.view.QujixinxiView;


/**
 * 取机信息
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface QujixinxiDao extends BaseMapper<QujixinxiEntity> {
	
	List<QujixinxiVO> selectListVO(@Param("ew") QueryWrapper<QujixinxiEntity> wrapper);
	
	QujixinxiVO selectVO(@Param("ew") QueryWrapper<QujixinxiEntity> wrapper);
	
	List<QujixinxiView> selectListView(@Param("ew") QueryWrapper<QujixinxiEntity> wrapper);

	List<QujixinxiView> selectListView(Page page,@Param("ew") QueryWrapper<QujixinxiEntity> wrapper);

	
	QujixinxiView selectView(@Param("ew") QueryWrapper<QujixinxiEntity> wrapper);
	

}
