package com.yb.entity.view;

import com.yb.entity.WurenjikepuEntity;

import com.baomidou.mybatisplus.annotation.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.yb.utils.EncryptUtil;
 

/**
 * 无人机科普
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@TableName("wurenjikepu")
public class WurenjikepuView  extends WurenjikepuEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public WurenjikepuView(){
	}
 
 	public WurenjikepuView(WurenjikepuEntity wurenjikepuEntity){
 	try {
			BeanUtils.copyProperties(wurenjikepuEntity,this);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
