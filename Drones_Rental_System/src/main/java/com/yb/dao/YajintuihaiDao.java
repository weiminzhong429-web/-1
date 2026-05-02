package com.yb.dao;

import com.yb.entity.YajintuihaiEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.YajintuihaiVO;
import com.yb.entity.view.YajintuihaiView;


/**
 * 押金退还
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface YajintuihaiDao extends BaseMapper<YajintuihaiEntity> {
	
	List<YajintuihaiVO> selectListVO(@Param("ew") QueryWrapper<YajintuihaiEntity> wrapper);
	
	YajintuihaiVO selectVO(@Param("ew") QueryWrapper<YajintuihaiEntity> wrapper);
	
	List<YajintuihaiView> selectListView(@Param("ew") QueryWrapper<YajintuihaiEntity> wrapper);

	List<YajintuihaiView> selectListView(Page page,@Param("ew") QueryWrapper<YajintuihaiEntity> wrapper);

	
	YajintuihaiView selectView(@Param("ew") QueryWrapper<YajintuihaiEntity> wrapper);
	

}
