package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.ForumreportEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.ForumreportVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.ForumreportView;


/**
 * 论坛举报
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:02
 */
public interface ForumreportService extends IService<ForumreportEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ForumreportVO> selectListVO(QueryWrapper<ForumreportEntity> wrapper);
   	
   	ForumreportVO selectVO(@Param("ew") QueryWrapper<ForumreportEntity> wrapper);
   	
   	List<ForumreportView> selectListView(QueryWrapper<ForumreportEntity> wrapper);
   	
   	ForumreportView selectView(@Param("ew") QueryWrapper<ForumreportEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<ForumreportEntity> wrapper);

   	

}

