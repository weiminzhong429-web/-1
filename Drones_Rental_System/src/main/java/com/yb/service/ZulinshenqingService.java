package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.ZulinshenqingEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.ZulinshenqingVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.ZulinshenqingView;


/**
 * 租赁申请
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface ZulinshenqingService extends IService<ZulinshenqingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ZulinshenqingVO> selectListVO(QueryWrapper<ZulinshenqingEntity> wrapper);
   	
   	ZulinshenqingVO selectVO(@Param("ew") QueryWrapper<ZulinshenqingEntity> wrapper);
   	
   	List<ZulinshenqingView> selectListView(QueryWrapper<ZulinshenqingEntity> wrapper);
   	
   	ZulinshenqingView selectView(@Param("ew") QueryWrapper<ZulinshenqingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<ZulinshenqingEntity> wrapper);

   	

}

