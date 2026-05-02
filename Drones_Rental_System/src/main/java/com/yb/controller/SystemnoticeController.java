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

import com.yb.entity.SystemnoticeEntity;
import com.yb.entity.view.SystemnoticeView;

import com.yb.service.SystemnoticeService;
import com.yb.utils.PageUtils;
import com.yb.utils.R;
import com.yb.utils.MPUtil;
import com.yb.utils.MapUtils;
import com.yb.utils.CommonUtil;
import java.io.IOException;

/**
 * 系统公告
 * 后端接口
 * @author 
 * @email 
 * @date 2025-12-24 23:03:02
 */
@RestController
@RequestMapping("/systemnotice")
public class SystemnoticeController {
    @Autowired
    private SystemnoticeService systemnoticeService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,SystemnoticeEntity systemnotice,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<SystemnoticeEntity> ew = new QueryWrapper<SystemnoticeEntity>();


        //查询结果
		PageUtils page = systemnoticeService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, systemnotice), params), params));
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
    public R list(@RequestParam Map<String, Object> params,SystemnoticeEntity systemnotice,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<SystemnoticeEntity> ew = new QueryWrapper<SystemnoticeEntity>();

        //查询结果
		PageUtils page = systemnoticeService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, systemnotice), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( SystemnoticeEntity systemnotice){
       	QueryWrapper<SystemnoticeEntity> ew = new QueryWrapper<SystemnoticeEntity>();
      	ew.allEq(MPUtil.allEQMapPre( systemnotice, "systemnotice"));
        return R.ok().put("data", systemnoticeService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(SystemnoticeEntity systemnotice){
        QueryWrapper< SystemnoticeEntity> ew = new QueryWrapper< SystemnoticeEntity>();
 		ew.allEq(MPUtil.allEQMapPre( systemnotice, "systemnotice"));
		SystemnoticeView systemnoticeView =  systemnoticeService.selectView(ew);
		return R.ok("查询系统公告成功").put("data", systemnoticeView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        SystemnoticeEntity systemnotice = systemnoticeService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(systemnotice,deSens);
        return R.ok().put("data", systemnotice);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        SystemnoticeEntity systemnotice = systemnoticeService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(systemnotice,deSens);
        return R.ok().put("data", systemnotice);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增系统公告")
    public R save(@RequestBody SystemnoticeEntity systemnotice, HttpServletRequest request){
        //ValidatorUtils.validateEntity(systemnotice);
        systemnoticeService.save(systemnotice);
        return R.ok().put("data",systemnotice.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增系统公告")
    @RequestMapping("/add")
    public R add(@RequestBody SystemnoticeEntity systemnotice, HttpServletRequest request){
        //ValidatorUtils.validateEntity(systemnotice);
        systemnoticeService.save(systemnotice);
        return R.ok().put("data",systemnotice.getId());
    }



     /**
     * 获取用户密保
     */
    @RequestMapping("/security")
    @IgnoreAuth
    public R security(@RequestParam String username){
        SystemnoticeEntity systemnotice = systemnoticeService.getOne(new QueryWrapper<SystemnoticeEntity>().eq("", username));
        return R.ok().put("data", systemnotice);
    }


    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @IgnoreAuth
    public R update(@RequestBody SystemnoticeEntity systemnotice, HttpServletRequest request){
        //ValidatorUtils.validateEntity(systemnotice);
        //全部更新
        systemnoticeService.updateById(systemnotice);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除系统公告")
    public R delete(@RequestBody Long[] ids){
        systemnoticeService.removeBatchByIds(Arrays.asList(ids));
        return R.ok();
    }

	/**
     * 前台智能排序
     */
	@IgnoreAuth
    @RequestMapping("/autoSort")
    public R autoSort(@RequestParam Map<String, Object> params,SystemnoticeEntity systemnotice, HttpServletRequest request,String pre){
        QueryWrapper<SystemnoticeEntity> ew = new QueryWrapper<SystemnoticeEntity>();
        Map<String, Object> newMap = new HashMap<String, Object>();
        Map<String, Object> param = new HashMap<String, Object>();
        // 组装参数
		Iterator<Map.Entry<String, Object>> it = param.entrySet().iterator();
		while (it.hasNext()) {
			Map.Entry<String, Object> entry = it.next();
			String key = entry.getKey();
			String newKey = entry.getKey();
			if (pre.endsWith(".")) {
				newMap.put(pre + newKey, entry.getValue());
			} else if (StringUtils.isEmpty(pre)) {
				newMap.put(newKey, entry.getValue());
			} else {
				newMap.put(pre + "." + newKey, entry.getValue());
			}
		}
		params.put("sort", "clicktime");
        params.put("order", "desc");

		PageUtils page = systemnoticeService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, systemnotice), params), params));
        return R.ok().put("data", page);
    }




    // hasAlipay:$hasAlipay




}
