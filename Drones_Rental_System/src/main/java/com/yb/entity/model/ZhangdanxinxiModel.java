package com.yb.entity.model;

import com.yb.entity.ZhangdanxinxiEntity;

import com.baomidou.mybatisplus.annotation.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 账单信息
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
public class ZhangdanxinxiModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 担保交易资金总额
	 */
	
	private String danbaojiaoyizijinzonge;
		
	/**
	 * 平台佣金总收入
	 */
	
	private String pingtaiyongjinzongshouru;
		
	/**
	 * 商家应结算总金额
	 */
	
	private String shangjiayingjiesuanzongjine;
		
	/**
	 * 账单日期
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date zhangdanriqi;
		
	/**
	 * 图片
	 */
	
	private String tupian;
				
	
	/**
	 * 设置：担保交易资金总额
	 */
	 
	public void setDanbaojiaoyizijinzonge(String danbaojiaoyizijinzonge) {
		this.danbaojiaoyizijinzonge = danbaojiaoyizijinzonge;
	}
	
	/**
	 * 获取：担保交易资金总额
	 */
	public String getDanbaojiaoyizijinzonge() {
		return danbaojiaoyizijinzonge;
	}
				
	
	/**
	 * 设置：平台佣金总收入
	 */
	 
	public void setPingtaiyongjinzongshouru(String pingtaiyongjinzongshouru) {
		this.pingtaiyongjinzongshouru = pingtaiyongjinzongshouru;
	}
	
	/**
	 * 获取：平台佣金总收入
	 */
	public String getPingtaiyongjinzongshouru() {
		return pingtaiyongjinzongshouru;
	}
				
	
	/**
	 * 设置：商家应结算总金额
	 */
	 
	public void setShangjiayingjiesuanzongjine(String shangjiayingjiesuanzongjine) {
		this.shangjiayingjiesuanzongjine = shangjiayingjiesuanzongjine;
	}
	
	/**
	 * 获取：商家应结算总金额
	 */
	public String getShangjiayingjiesuanzongjine() {
		return shangjiayingjiesuanzongjine;
	}
				
	
	/**
	 * 设置：账单日期
	 */
	 
	public void setZhangdanriqi(Date zhangdanriqi) {
		this.zhangdanriqi = zhangdanriqi;
	}
	
	/**
	 * 获取：账单日期
	 */
	public Date getZhangdanriqi() {
		return zhangdanriqi;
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
