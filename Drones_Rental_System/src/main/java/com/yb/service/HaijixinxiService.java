package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.HaijixinxiEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.HaijixinxiVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.HaijixinxiView;


/**
 * 还机信息
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface HaijixinxiService extends IService<HaijixinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<HaijixinxiVO> selectListVO(QueryWrapper<HaijixinxiEntity> wrapper);
   	
   	HaijixinxiVO selectVO(@Param("ew") QueryWrapper<HaijixinxiEntity> wrapper);
   	
   	List<HaijixinxiView> selectListView(QueryWrapper<HaijixinxiEntity> wrapper);
   	
   	HaijixinxiView selectView(@Param("ew") QueryWrapper<HaijixinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<HaijixinxiEntity> wrapper);

   	

}

