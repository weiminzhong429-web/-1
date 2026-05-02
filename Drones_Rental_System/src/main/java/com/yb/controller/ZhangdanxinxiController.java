package com.yb.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import com.yb.utils.*;
import java.util.stream.Collectors;
import jakarta.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.yb.annotation.IgnoreAuth;
import com.yb.annotation.SysLog;

import com.yb.entity.ZhangdanxinxiEntity;
import com.yb.entity.view.ZhangdanxinxiView;

import com.yb.service.ZhangdanxinxiService;
import com.yb.utils.PageUtils;
import com.yb.utils.R;
import com.yb.utils.MPUtil;
import com.yb.utils.MapUtils;
import com.yb.utils.CommonUtil;
import java.io.IOException;

/**
 * 账单信息
 * 后端接口
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@RestController
@RequestMapping("/zhangdanxinxi")
public class ZhangdanxinxiController {
    @Autowired
    private ZhangdanxinxiService zhangdanxinxiService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ZhangdanxinxiEntity zhangdanxinxi,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<ZhangdanxinxiEntity> ew = new QueryWrapper<ZhangdanxinxiEntity>();


        //查询结果
		PageUtils page = zhangdanxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, zhangdanxinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,ZhangdanxinxiEntity zhangdanxinxi,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd") Date zhangdanriqistart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd") Date zhangdanriqiend,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<ZhangdanxinxiEntity> ew = new QueryWrapper<ZhangdanxinxiEntity>();
        if(zhangdanriqistart!=null) ew.ge("zhangdanriqi", zhangdanriqistart);
        if(zhangdanriqiend!=null) ew.le("zhangdanriqi", zhangdanriqiend);

        //查询结果
		PageUtils page = zhangdanxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, zhangdanxinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ZhangdanxinxiEntity zhangdanxinxi){
       	QueryWrapper<ZhangdanxinxiEntity> ew = new QueryWrapper<ZhangdanxinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( zhangdanxinxi, "zhangdanxinxi"));
        return R.ok().put("data", zhangdanxinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ZhangdanxinxiEntity zhangdanxinxi){
        QueryWrapper< ZhangdanxinxiEntity> ew = new QueryWrapper< ZhangdanxinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( zhangdanxinxi, "zhangdanxinxi"));
		ZhangdanxinxiView zhangdanxinxiView =  zhangdanxinxiService.selectView(ew);
		return R.ok("查询账单信息成功").put("data", zhangdanxinxiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ZhangdanxinxiEntity zhangdanxinxi = zhangdanxinxiService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(zhangdanxinxi,deSens);
        return R.ok().put("data", zhangdanxinxi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ZhangdanxinxiEntity zhangdanxinxi = zhangdanxinxiService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(zhangdanxinxi,deSens);
        return R.ok().put("data", zhangdanxinxi);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增账单信息")
    public R save(@RequestBody ZhangdanxinxiEntity zhangdanxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(zhangdanxinxi);
        zhangdanxinxiService.save(zhangdanxinxi);
        return R.ok().put("data",zhangdanxinxi.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增账单信息")
    @RequestMapping("/add")
    public R add(@RequestBody ZhangdanxinxiEntity zhangdanxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(zhangdanxinxi);
        zhangdanxinxiService.save(zhangdanxinxi);
        return R.ok().put("data",zhangdanxinxi.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改账单信息")
    public R update(@RequestBody ZhangdanxinxiEntity zhangdanxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(zhangdanxinxi);
        //全部更新
        zhangdanxinxiService.updateById(zhangdanxinxi);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除账单信息")
    public R delete(@RequestBody Long[] ids){
        zhangdanxinxiService.removeBatchByIds(Arrays.asList(ids));
        return R.ok();
    }





    // hasAlipay:否




}
