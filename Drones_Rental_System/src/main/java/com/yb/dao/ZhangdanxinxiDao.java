package com.yb.dao;

import com.yb.entity.ZhangdanxinxiEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.ZhangdanxinxiVO;
import com.yb.entity.view.ZhangdanxinxiView;


/**
 * 账单信息
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface ZhangdanxinxiDao extends BaseMapper<ZhangdanxinxiEntity> {
	
	List<ZhangdanxinxiVO> selectListVO(@Param("ew") QueryWrapper<ZhangdanxinxiEntity> wrapper);
	
	ZhangdanxinxiVO selectVO(@Param("ew") QueryWrapper<ZhangdanxinxiEntity> wrapper);
	
	List<ZhangdanxinxiView> selectListView(@Param("ew") QueryWrapper<ZhangdanxinxiEntity> wrapper);

	List<ZhangdanxinxiView> selectListView(Page page,@Param("ew") QueryWrapper<ZhangdanxinxiEntity> wrapper);

	
	ZhangdanxinxiView selectView(@Param("ew") QueryWrapper<ZhangdanxinxiEntity> wrapper);
	

}
