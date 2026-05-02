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
 * 无人机科普
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@TableName("wurenjikepu")
public class WurenjikepuEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public WurenjikepuEntity() {
		
	}
	
	public WurenjikepuEntity(T t) {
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
	 * 标题
	 */
					
	private String biaoti;
	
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
	 * 设置：标题
	 */
	public void setBiaoti(String biaoti) {
		this.biaoti = biaoti;
	}
	/**
	 * 获取：标题
	 */
	public String getBiaoti() {
		return biaoti;
	}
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
