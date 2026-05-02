package com.yb.entity;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import com.baomidou.mybatisplus.annotation.*;
import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.TableField;


/**
 * 账单信息
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@TableName("zhangdanxinxi")
public class ZhangdanxinxiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public ZhangdanxinxiEntity() {
		
	}
	
	public ZhangdanxinxiEntity(T t) {
		try {
			BeanUtils.copyProperties(t,this);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	
	/**
	 * 主键id
	 */
    @TableId(type = IdType.AUTO)
	private Long id;
	/**
	 * 平台总交易总额
	 */
					
	private String pingtaizongjiaoyizonge;
	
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
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date zhangdanriqi;
	
	/**
	 * 图片
	 */
					
	private String tupian;
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：平台总交易总额
	 */
	public void setPingtaizongjiaoyizonge(String pingtaizongjiaoyizonge) {
		this.pingtaizongjiaoyizonge = pingtaizongjiaoyizonge;
	}
	/**
	 * 获取：平台总交易总额
	 */
	public String getPingtaizongjiaoyizonge() {
		return pingtaizongjiaoyizonge;
	}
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
