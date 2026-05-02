package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.WeixiushenqingEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.WeixiushenqingVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.WeixiushenqingView;


/**
 * 维修申请
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface WeixiushenqingService extends IService<WeixiushenqingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeixiushenqingVO> selectListVO(QueryWrapper<WeixiushenqingEntity> wrapper);
   	
   	WeixiushenqingVO selectVO(@Param("ew") QueryWrapper<WeixiushenqingEntity> wrapper);
   	
   	List<WeixiushenqingView> selectListView(QueryWrapper<WeixiushenqingEntity> wrapper);
   	
   	WeixiushenqingView selectView(@Param("ew") QueryWrapper<WeixiushenqingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<WeixiushenqingEntity> wrapper);

   	

}

