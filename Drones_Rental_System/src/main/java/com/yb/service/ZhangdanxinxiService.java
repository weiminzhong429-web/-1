package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.ZhangdanxinxiEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.ZhangdanxinxiVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.ZhangdanxinxiView;


/**
 * 账单信息
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface ZhangdanxinxiService extends IService<ZhangdanxinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ZhangdanxinxiVO> selectListVO(QueryWrapper<ZhangdanxinxiEntity> wrapper);
   	
   	ZhangdanxinxiVO selectVO(@Param("ew") QueryWrapper<ZhangdanxinxiEntity> wrapper);
   	
   	List<ZhangdanxinxiView> selectListView(QueryWrapper<ZhangdanxinxiEntity> wrapper);
   	
   	ZhangdanxinxiView selectView(@Param("ew") QueryWrapper<ZhangdanxinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<ZhangdanxinxiEntity> wrapper);

   	

}

