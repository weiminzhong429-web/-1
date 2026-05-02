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
 * 押金退还
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@TableName("yajintuihai")
public class YajintuihaiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public YajintuihaiEntity() {
		
	}
	
	public YajintuihaiEntity(T t) {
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
	 * 店铺名称
	 */
					
	private String dianpumingcheng;
	
	/**
	 * 商品名称
	 */
					
	private String shangpinmingcheng;
	
	/**
	 * 品牌
	 */
					
	private String pinpai;
	
	/**
	 * 商品类型
	 */
					
	private String shangpinleixing;
	
	/**
	 * 型号
	 */
					
	private String xinghao;
	
	/**
	 * 颜色
	 */
					
	private String yanse;
	
	/**
	 * 大小
	 */
					
	private String daxiao;
	
	/**
	 * 重量
	 */
					
	private String zhongliang;
	
	/**
	 * 续航
	 */
					
	private String xuhang;
	
	/**
	 * 规格
	 */
					
	private String guige;
	
	/**
	 * 电池数量
	 */
					
	private String dianchishuliang;
	
	/**
	 * 图片
	 */
					
	private String tupian;
	
	/**
	 * 商家账号
	 */
					
	private String shangjiazhanghao;
	
	/**
	 * 商家姓名
	 */
					
	private String shangjiaxingming;
	
	/**
	 * 押金金额
	 */
					
	private Double yajinjine;
	
	/**
	 * 租金/小时
	 */
					
	private Double zujin;
	
	/**
	 * 账号
	 */
					
	private String zhanghao;
	
	/**
	 * 姓名
	 */
					
	private String xingming;
	
	/**
	 * 使用目的
	 */
					
	private String shiyongmude;
	
	/**
	 * 租赁数量
	 */
					
	private Integer zulinshuliang;
	
	/**
	 * 取机时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date qujishijian;
	
	/**
	 * 还机时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date haijishijian;
	
	/**
	 * 租赁时长
	 */
					
	private String zulinshizhang;
	
	/**
	 * 总价
	 */
					
	private Double zongjia;
	
	/**
	 * 跨表用户id
	 */
					
	private Long crossuserid;
	
	/**
	 * 跨表主键id
	 */
					
	private Long crossrefid;
	
	/**
	 * 是否支付
	 */
					
	private String ispay;
	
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
	 * 设置：店铺名称
	 */
	public void setDianpumingcheng(String dianpumingcheng) {
		this.dianpumingcheng = dianpumingcheng;
	}
	/**
	 * 获取：店铺名称
	 */
	public String getDianpumingcheng() {
		return dianpumingcheng;
	}
	/**
	 * 设置：商品名称
	 */
	public void setShangpinmingcheng(String shangpinmingcheng) {
		this.shangpinmingcheng = shangpinmingcheng;
	}
	/**
	 * 获取：商品名称
	 */
	public String getShangpinmingcheng() {
		return shangpinmingcheng;
	}
	/**
	 * 设置：品牌
	 */
	public void setPinpai(String pinpai) {
		this.pinpai = pinpai;
	}
	/**
	 * 获取：品牌
	 */
	public String getPinpai() {
		return pinpai;
	}
	/**
	 * 设置：商品类型
	 */
	public void setShangpinleixing(String shangpinleixing) {
		this.shangpinleixing = shangpinleixing;
	}
	/**
	 * 获取：商品类型
	 */
	public String getShangpinleixing() {
		return shangpinleixing;
	}
	/**
	 * 设置：型号
	 */
	public void setXinghao(String xinghao) {
		this.xinghao = xinghao;
	}
	/**
	 * 获取：型号
	 */
	public String getXinghao() {
		return xinghao;
	}
	/**
	 * 设置：颜色
	 */
	public void setYanse(String yanse) {
		this.yanse = yanse;
	}
	/**
	 * 获取：颜色
	 */
	public String getYanse() {
		return yanse;
	}
	/**
	 * 设置：大小
	 */
	public void setDaxiao(String daxiao) {
		this.daxiao = daxiao;
	}
	/**
	 * 获取：大小
	 */
	public String getDaxiao() {
		return daxiao;
	}
	/**
	 * 设置：重量
	 */
	public void setZhongliang(String zhongliang) {
		this.zhongliang = zhongliang;
	}
	/**
	 * 获取：重量
	 */
	public String getZhongliang() {
		return zhongliang;
	}
	/**
	 * 设置：续航
	 */
	public void setXuhang(String xuhang) {
		this.xuhang = xuhang;
	}
	/**
	 * 获取：续航
	 */
	public String getXuhang() {
		return xuhang;
	}
	/**
	 * 设置：规格
	 */
	public void setGuige(String guige) {
		this.guige = guige;
	}
	/**
	 * 获取：规格
	 */
	public String getGuige() {
		return guige;
	}
	/**
	 * 设置：电池数量
	 */
	public void setDianchishuliang(String dianchishuliang) {
		this.dianchishuliang = dianchishuliang;
	}
	/**
	 * 获取：电池数量
	 */
	public String getDianchishuliang() {
		return dianchishuliang;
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
	/**
	 * 设置：商家账号
	 */
	public void setShangjiazhanghao(String shangjiazhanghao) {
		this.shangjiazhanghao = shangjiazhanghao;
	}
	/**
	 * 获取：商家账号
	 */
	public String getShangjiazhanghao() {
		return shangjiazhanghao;
	}
	/**
	 * 设置：商家姓名
	 */
	public void setShangjiaxingming(String shangjiaxingming) {
		this.shangjiaxingming = shangjiaxingming;
	}
	/**
	 * 获取：商家姓名
	 */
	public String getShangjiaxingming() {
		return shangjiaxingming;
	}
	/**
	 * 设置：押金金额
	 */
	public void setYajinjine(Double yajinjine) {
		this.yajinjine = yajinjine;
	}
	/**
	 * 获取：押金金额
	 */
	public Double getYajinjine() {
		return yajinjine;
	}
	/**
	 * 设置：租金/小时
	 */
	public void setZujin(Double zujin) {
		this.zujin = zujin;
	}
	/**
	 * 获取：租金/小时
	 */
	public Double getZujin() {
		return zujin;
	}
	/**
	 * 设置：账号
	 */
	public void setZhanghao(String zhanghao) {
		this.zhanghao = zhanghao;
	}
	/**
	 * 获取：账号
	 */
	public String getZhanghao() {
		return zhanghao;
	}
	/**
	 * 设置：姓名
	 */
	public void setXingming(String xingming) {
		this.xingming = xingming;
	}
	/**
	 * 获取：姓名
	 */
	public String getXingming() {
		return xingming;
	}
	/**
	 * 设置：使用目的
	 */
	public void setShiyongmude(String shiyongmude) {
		this.shiyongmude = shiyongmude;
	}
	/**
	 * 获取：使用目的
	 */
	public String getShiyongmude() {
		return shiyongmude;
	}
	/**
	 * 设置：租赁数量
	 */
	public void setZulinshuliang(Integer zulinshuliang) {
		this.zulinshuliang = zulinshuliang;
	}
	/**
	 * 获取：租赁数量
	 */
	public Integer getZulinshuliang() {
		return zulinshuliang;
	}
	/**
	 * 设置：取机时间
	 */
	public void setQujishijian(Date qujishijian) {
		this.qujishijian = qujishijian;
	}
	/**
	 * 获取：取机时间
	 */
	public Date getQujishijian() {
		return qujishijian;
	}
	/**
	 * 设置：还机时间
	 */
	public void setHaijishijian(Date haijishijian) {
		this.haijishijian = haijishijian;
	}
	/**
	 * 获取：还机时间
	 */
	public Date getHaijishijian() {
		return haijishijian;
	}
	/**
	 * 设置：租赁时长
	 */
	public void setZulinshizhang(String zulinshizhang) {
		this.zulinshizhang = zulinshizhang;
	}
	/**
	 * 获取：租赁时长
	 */
	public String getZulinshizhang() {
		return zulinshizhang;
	}
	/**
	 * 设置：总价
	 */
	public void setZongjia(Double zongjia) {
		this.zongjia = zongjia;
	}
	/**
	 * 获取：总价
	 */
	public Double getZongjia() {
		return zongjia;
	}
	/**
	 * 设置：跨表用户id
	 */
	public void setCrossuserid(Long crossuserid) {
		this.crossuserid = crossuserid;
	}
	/**
	 * 获取：跨表用户id
	 */
	public Long getCrossuserid() {
		return crossuserid;
	}
	/**
	 * 设置：跨表主键id
	 */
	public void setCrossrefid(Long crossrefid) {
		this.crossrefid = crossrefid;
	}
	/**
	 * 获取：跨表主键id
	 */
	public Long getCrossrefid() {
		return crossrefid;
	}
	/**
	 * 设置：是否支付
	 */
	public void setIspay(String ispay) {
		this.ispay = ispay;
	}
	/**
	 * 获取：是否支付
	 */
	public String getIspay() {
		return ispay;
	}
}
