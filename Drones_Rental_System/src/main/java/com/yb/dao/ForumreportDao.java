package com.yb.dao;

import com.yb.entity.ForumreportEntity;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import org.apache.ibatis.annotations.Param;
import com.yb.entity.vo.ForumreportVO;
import com.yb.entity.view.ForumreportView;


/**
 * 论坛举报
 * 
 * @author 
 * @email 
 * @date 2025-12-24 23:03:02
 */
public interface ForumreportDao extends BaseMapper<ForumreportEntity> {
	
	List<ForumreportVO> selectListVO(@Param("ew") QueryWrapper<ForumreportEntity> wrapper);
	
	ForumreportVO selectVO(@Param("ew") QueryWrapper<ForumreportEntity> wrapper);
	
	List<ForumreportView> selectListView(@Param("ew") QueryWrapper<ForumreportEntity> wrapper);

	List<ForumreportView> selectListView(Page page,@Param("ew") QueryWrapper<ForumreportEntity> wrapper);

	
	ForumreportView selectView(@Param("ew") QueryWrapper<ForumreportEntity> wrapper);
	

}
