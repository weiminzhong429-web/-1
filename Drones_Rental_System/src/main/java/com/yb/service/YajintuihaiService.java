package com.yb.service;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.yb.utils.PageUtils;
import com.yb.entity.YajintuihaiEntity;
import java.util.List;
import java.util.Map;
import com.yb.entity.vo.YajintuihaiVO;
import org.apache.ibatis.annotations.Param;
import com.yb.entity.view.YajintuihaiView;


/**
 * 押金退还
 *
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public interface YajintuihaiService extends IService<YajintuihaiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<YajintuihaiVO> selectListVO(QueryWrapper<YajintuihaiEntity> wrapper);
   	
   	YajintuihaiVO selectVO(@Param("ew") QueryWrapper<YajintuihaiEntity> wrapper);
   	
   	List<YajintuihaiView> selectListView(QueryWrapper<YajintuihaiEntity> wrapper);
   	
   	YajintuihaiView selectView(@Param("ew") QueryWrapper<YajintuihaiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,QueryWrapper<YajintuihaiEntity> wrapper);

   	

}

