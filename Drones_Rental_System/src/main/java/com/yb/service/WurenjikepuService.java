package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.WurenjikepuEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.WurenjikepuVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.WurenjikepuView;


/**
 * 无人机科普
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface WurenjikepuService extends IService<WurenjikepuEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WurenjikepuVO> selectListVO(QueryWrapper<WurenjikepuEntity> wrapper);
   	
   	WurenjikepuVO selectVO(@Param("ew") QueryWrapper<WurenjikepuEntity> wrapper);
   	
   	List<WurenjikepuView> selectListView(QueryWrapper<WurenjikepuEntity> wrapper);
   	
   	WurenjikepuView selectView(@Param("ew") QueryWrapper<WurenjikepuEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<WurenjikepuEntity> wrapper);

   	

}

