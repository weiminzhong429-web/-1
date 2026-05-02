package com.yb.entity.model;

import com.yb.entity.WurenjikepuEntity;

import com.baomidou.mybatisplus.annotation.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 无人机科普
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public class WurenjikepuModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 科普类型
	 */
	
	private String kepuleixing;
		
	/**
	 * 应用场景
	 */
	
	private String yingyongchangjing;
		
	/**
	 * 操作要点
	 */
	
	private String caozuoyaodian;
		
	/**
	 * 文章详情
	 */
	
	private String wenzhangxiangqing;
		
	/**
	 * 图片
	 */
	
	private String tupian;
				
	
	/**
	 * 设置：科普类型
	 */
	 
	public void setKepuleixing(String kepuleixing) {
		this.kepuleixing = kepuleixing;
	}
	
	/**
	 * 获取：科普类型
	 */
	public String getKepuleixing() {
		return kepuleixing;
	}
				
	
	/**
	 * 设置：应用场景
	 */
	 
	public void setYingyongchangjing(String yingyongchangjing) {
		this.yingyongchangjing = yingyongchangjing;
	}
	
	/**
	 * 获取：应用场景
	 */
	public String getYingyongchangjing() {
		return yingyongchangjing;
	}
				
	
	/**
	 * 设置：操作要点
	 */
	 
	public void setCaozuoyaodian(String caozuoyaodian) {
		this.caozuoyaodian = caozuoyaodian;
	}
	
	/**
	 * 获取：操作要点
	 */
	public String getCaozuoyaodian() {
		return caozuoyaodian;
	}
				
	
	/**
	 * 设置：文章详情
	 */
	 
	public void setWenzhangxiangqing(String wenzhangxiangqing) {
		this.wenzhangxiangqing = wenzhangxiangqing;
	}
	
	/**
	 * 获取：文章详情
	 */
	public String getWenzhangxiangqing() {
		return wenzhangxiangqing;
	}
				
	
	/**
	 * 设置：图片
	 */
	 
	public void setTupian(String tupian) {
		this.tupian = tupian;
	}
	
	/**
	 * 获取：图片
	 */
	public String getTupian() {
		return tupian;
	}
			
}
