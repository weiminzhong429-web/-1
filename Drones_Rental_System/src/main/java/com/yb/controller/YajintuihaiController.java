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

import com.yb.entity.YajintuihaiEntity;
import com.yb.entity.view.YajintuihaiView;

import com.yb.service.YajintuihaiService;
import com.yb.utils.PageUtils;
import com.yb.utils.R;
import com.yb.utils.MPUtil;
import com.yb.utils.MapUtils;
import com.yb.utils.CommonUtil;
import java.io.IOException;

/**
 * 押金退还
 * 后端接口
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@RestController
@RequestMapping("/yajintuihai")
public class YajintuihaiController {
    @Autowired
    private YajintuihaiService yajintuihaiService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YajintuihaiEntity yajintuihai,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			yajintuihai.setShangjiazhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yonghu")) {
			yajintuihai.setZhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        QueryWrapper<YajintuihaiEntity> ew = new QueryWrapper<YajintuihaiEntity>();


        //查询结果
		PageUtils page = yajintuihaiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yajintuihai), params), params));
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
    public R list(@RequestParam Map<String, Object> params,YajintuihaiEntity yajintuihai,
                @RequestParam(required = false) Double yajinjinestart,
                @RequestParam(required = false) Double yajinjineend,
                @RequestParam(required = false) Double zujinstart,
                @RequestParam(required = false) Double zujinend,
                @RequestParam(required = false) Double zulinshuliangstart,
                @RequestParam(required = false) Double zulinshuliangend,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date qujishijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date qujishijianend,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date haijishijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date haijishijianend,
                @RequestParam(required = false) Double zongjiastart,
                @RequestParam(required = false) Double zongjiaend,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<YajintuihaiEntity> ew = new QueryWrapper<YajintuihaiEntity>();
        if(yajinjinestart!=null) ew.ge("yajinjine", yajinjinestart);
        if(yajinjineend!=null) ew.le("yajinjine", yajinjineend);
        if(zujinstart!=null) ew.ge("zujin", zujinstart);
        if(zujinend!=null) ew.le("zujin", zujinend);
        if(zulinshuliangstart!=null) ew.ge("zulinshuliang", zulinshuliangstart);
        if(zulinshuliangend!=null) ew.le("zulinshuliang", zulinshuliangend);
        if(qujishijianstart!=null) ew.ge("qujishijian", qujishijianstart);
        if(qujishijianend!=null) ew.le("qujishijian", qujishijianend);
        if(haijishijianstart!=null) ew.ge("haijishijian", haijishijianstart);
        if(haijishijianend!=null) ew.le("haijishijian", haijishijianend);
        if(zongjiastart!=null) ew.ge("zongjia", zongjiastart);
        if(zongjiaend!=null) ew.le("zongjia", zongjiaend);

        //查询结果
		PageUtils page = yajintuihaiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yajintuihai), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YajintuihaiEntity yajintuihai){
       	QueryWrapper<YajintuihaiEntity> ew = new QueryWrapper<YajintuihaiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yajintuihai, "yajintuihai"));
        return R.ok().put("data", yajintuihaiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YajintuihaiEntity yajintuihai){
        QueryWrapper< YajintuihaiEntity> ew = new QueryWrapper< YajintuihaiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yajintuihai, "yajintuihai"));
		YajintuihaiView yajintuihaiView =  yajintuihaiService.selectView(ew);
		return R.ok("查询押金退还成功").put("data", yajintuihaiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YajintuihaiEntity yajintuihai = yajintuihaiService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(yajintuihai,deSens);
        return R.ok().put("data", yajintuihai);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YajintuihaiEntity yajintuihai = yajintuihaiService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(yajintuihai,deSens);
        return R.ok().put("data", yajintuihai);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增押金退还")
    public R save(@RequestBody YajintuihaiEntity yajintuihai, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yajintuihai);
        yajintuihaiService.save(yajintuihai);
        return R.ok().put("data",yajintuihai.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增押金退还")
    @RequestMapping("/add")
    public R add(@RequestBody YajintuihaiEntity yajintuihai, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yajintuihai);
        yajintuihaiService.save(yajintuihai);
        return R.ok().put("data",yajintuihai.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改押金退还")
    public R update(@RequestBody YajintuihaiEntity yajintuihai, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yajintuihai);
        //全部更新
        yajintuihaiService.updateById(yajintuihai);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除押金退还")
    public R delete(@RequestBody Long[] ids){
        yajintuihaiService.removeBatchByIds(Arrays.asList(ids));
        return R.ok();
    }





    // hasAlipay:否




}
