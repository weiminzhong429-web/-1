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

import com.yb.entity.ForumreportEntity;
import com.yb.entity.view.ForumreportView;

import com.yb.service.ForumreportService;
import com.yb.utils.PageUtils;
import com.yb.utils.R;
import com.yb.utils.MPUtil;
import com.yb.utils.MapUtils;
import com.yb.utils.CommonUtil;
import java.io.IOException;

/**
 * 论坛举报
 * 后端接口
 * @author 
 * @email 
 * @date 2025-12-24 23:03:02
 */
@RestController
@RequestMapping("/forumreport")
public class ForumreportController {
    @Autowired
    private ForumreportService forumreportService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ForumreportEntity forumreport,
		HttpServletRequest request){
        if(!request.getSession().getAttribute("role").toString().equals("管理员")) {
            forumreport.setUserid((Long)request.getSession().getAttribute("userId"));
        }
        //设置查询条件
        QueryWrapper<ForumreportEntity> ew = new QueryWrapper<ForumreportEntity>();


        //查询结果
		PageUtils page = forumreportService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, forumreport), params), params));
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
    public R list(@RequestParam Map<String, Object> params,ForumreportEntity forumreport,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<ForumreportEntity> ew = new QueryWrapper<ForumreportEntity>();

        //查询结果
		PageUtils page = forumreportService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, forumreport), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ForumreportEntity forumreport){
       	QueryWrapper<ForumreportEntity> ew = new QueryWrapper<ForumreportEntity>();
      	ew.allEq(MPUtil.allEQMapPre( forumreport, "forumreport"));
        return R.ok().put("data", forumreportService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ForumreportEntity forumreport){
        QueryWrapper< ForumreportEntity> ew = new QueryWrapper< ForumreportEntity>();
 		ew.allEq(MPUtil.allEQMapPre( forumreport, "forumreport"));
		ForumreportView forumreportView =  forumreportService.selectView(ew);
		return R.ok("查询论坛举报成功").put("data", forumreportView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ForumreportEntity forumreport = forumreportService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(forumreport,deSens);
        return R.ok().put("data", forumreport);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ForumreportEntity forumreport = forumreportService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(forumreport,deSens);
        return R.ok().put("data", forumreport);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增论坛举报")
    public R save(@RequestBody ForumreportEntity forumreport, HttpServletRequest request){
        //ValidatorUtils.validateEntity(forumreport);
        if(forumreport.getUserid()==null){
            forumreport.setUserid((Long) request.getSession().getAttribute("userId"));
        }
        forumreportService.save(forumreport);
        return R.ok().put("data",forumreport.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增论坛举报")
    @RequestMapping("/add")
    public R add(@RequestBody ForumreportEntity forumreport, HttpServletRequest request){
        //ValidatorUtils.validateEntity(forumreport);
        forumreportService.save(forumreport);
        return R.ok().put("data",forumreport.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改论坛举报")
    public R update(@RequestBody ForumreportEntity forumreport, HttpServletRequest request){
        //ValidatorUtils.validateEntity(forumreport);
        //全部更新
        forumreportService.updateById(forumreport);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除论坛举报")
    public R delete(@RequestBody Long[] ids){
        forumreportService.removeBatchByIds(Arrays.asList(ids));
        return R.ok();
    }





    // hasAlipay:否




}
