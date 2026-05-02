package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.WeixiuxinxiEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.WeixiuxinxiVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.WeixiuxinxiView;


/**
 * 维修信息
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface WeixiuxinxiService extends IService<WeixiuxinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeixiuxinxiVO> selectListVO(QueryWrapper<WeixiuxinxiEntity> wrapper);
   	
   	WeixiuxinxiVO selectVO(@Param("ew") QueryWrapper<WeixiuxinxiEntity> wrapper);
   	
   	List<WeixiuxinxiView> selectListView(QueryWrapper<WeixiuxinxiEntity> wrapper);
   	
   	WeixiuxinxiView selectView(@Param("ew") QueryWrapper<WeixiuxinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<WeixiuxinxiEntity> wrapper);

   	

}

