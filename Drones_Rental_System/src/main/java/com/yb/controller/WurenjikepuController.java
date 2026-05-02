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

import com.yb.entity.WurenjikepuEntity;
import com.yb.entity.view.WurenjikepuView;

import com.yb.service.WurenjikepuService;
import com.yb.utils.PageUtils;
import com.yb.utils.R;
import com.yb.utils.MPUtil;
import com.yb.utils.MapUtils;
import com.yb.utils.CommonUtil;
import java.io.IOException;

/**
 * 无人机科普
 * 后端接口
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@RestController
@RequestMapping("/wurenjikepu")
public class WurenjikepuController {
    @Autowired
    private WurenjikepuService wurenjikepuService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,WurenjikepuEntity wurenjikepu,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<WurenjikepuEntity> ew = new QueryWrapper<WurenjikepuEntity>();


        //查询结果
		PageUtils page = wurenjikepuService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, wurenjikepu), params), params));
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
    public R list(@RequestParam Map<String, Object> params,WurenjikepuEntity wurenjikepu,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<WurenjikepuEntity> ew = new QueryWrapper<WurenjikepuEntity>();

        //查询结果
		PageUtils page = wurenjikepuService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, wurenjikepu), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( WurenjikepuEntity wurenjikepu){
       	QueryWrapper<WurenjikepuEntity> ew = new QueryWrapper<WurenjikepuEntity>();
      	ew.allEq(MPUtil.allEQMapPre( wurenjikepu, "wurenjikepu"));
        return R.ok().put("data", wurenjikepuService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(WurenjikepuEntity wurenjikepu){
        QueryWrapper< WurenjikepuEntity> ew = new QueryWrapper< WurenjikepuEntity>();
 		ew.allEq(MPUtil.allEQMapPre( wurenjikepu, "wurenjikepu"));
		WurenjikepuView wurenjikepuView =  wurenjikepuService.selectView(ew);
		return R.ok("查询无人机科普成功").put("data", wurenjikepuView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        WurenjikepuEntity wurenjikepu = wurenjikepuService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(wurenjikepu,deSens);
        return R.ok().put("data", wurenjikepu);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        WurenjikepuEntity wurenjikepu = wurenjikepuService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(wurenjikepu,deSens);
        return R.ok().put("data", wurenjikepu);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增无人机科普")
    public R save(@RequestBody WurenjikepuEntity wurenjikepu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(wurenjikepu);
        wurenjikepuService.save(wurenjikepu);
        return R.ok().put("data",wurenjikepu.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增无人机科普")
    @RequestMapping("/add")
    public R add(@RequestBody WurenjikepuEntity wurenjikepu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(wurenjikepu);
        wurenjikepuService.save(wurenjikepu);
        return R.ok().put("data",wurenjikepu.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改无人机科普")
    public R update(@RequestBody WurenjikepuEntity wurenjikepu, HttpServletRequest request){
        //ValidatorUtils.validateEntity(wurenjikepu);
        //全部更新
        wurenjikepuService.updateById(wurenjikepu);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除无人机科普")
    public R delete(@RequestBody Long[] ids){
        wurenjikepuService.removeBatchByIds(Arrays.asList(ids));
        return R.ok();
    }





    // hasAlipay:否




}
