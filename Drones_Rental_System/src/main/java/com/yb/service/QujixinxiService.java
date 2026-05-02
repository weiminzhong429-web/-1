package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.QujixinxiEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.QujixinxiVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.QujixinxiView;


/**
 * 取机信息
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface QujixinxiService extends IService<QujixinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<QujixinxiVO> selectListVO(QueryWrapper<QujixinxiEntity> wrapper);
   	
   	QujixinxiVO selectVO(@Param("ew") QueryWrapper<QujixinxiEntity> wrapper);
   	
   	List<QujixinxiView> selectListView(QueryWrapper<QujixinxiEntity> wrapper);
   	
   	QujixinxiView selectView(@Param("ew") QueryWrapper<QujixinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<QujixinxiEntity> wrapper);

   	

}

