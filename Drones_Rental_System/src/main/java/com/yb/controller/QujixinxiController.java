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

import com.yb.entity.QujixinxiEntity;
import com.yb.entity.view.QujixinxiView;

import com.yb.service.QujixinxiService;
import com.yb.utils.PageUtils;
import com.yb.utils.R;
import com.yb.utils.MPUtil;
import com.yb.utils.MapUtils;
import com.yb.utils.CommonUtil;
import java.io.IOException;

/**
 * 取机信息
 * 后端接口
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@RestController
@RequestMapping("/qujixinxi")
public class QujixinxiController {
    @Autowired
    private QujixinxiService qujixinxiService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,QujixinxiEntity qujixinxi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			qujixinxi.setShangjiazhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yonghu")) {
			qujixinxi.setZhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        QueryWrapper<QujixinxiEntity> ew = new QueryWrapper<QujixinxiEntity>();


        //查询结果
		PageUtils page = qujixinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, qujixinxi), params), params));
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
    public R list(@RequestParam Map<String, Object> params,QujixinxiEntity qujixinxi,
                @RequestParam(required = false) Double yajinjinestart,
                @RequestParam(required = false) Double yajinjineend,
                @RequestParam(required = false) Double zujinstart,
                @RequestParam(required = false) Double zujinend,
                @RequestParam(required = false) Double zulinshuliangstart,
                @RequestParam(required = false) Double zulinshuliangend,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date qujishijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date qujishijianend,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<QujixinxiEntity> ew = new QueryWrapper<QujixinxiEntity>();
        if(yajinjinestart!=null) ew.ge("yajinjine", yajinjinestart);
        if(yajinjineend!=null) ew.le("yajinjine", yajinjineend);
        if(zujinstart!=null) ew.ge("zujin", zujinstart);
        if(zujinend!=null) ew.le("zujin", zujinend);
        if(zulinshuliangstart!=null) ew.ge("zulinshuliang", zulinshuliangstart);
        if(zulinshuliangend!=null) ew.le("zulinshuliang", zulinshuliangend);
        if(qujishijianstart!=null) ew.ge("qujishijian", qujishijianstart);
        if(qujishijianend!=null) ew.le("qujishijian", qujishijianend);

        //查询结果
		PageUtils page = qujixinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, qujixinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( QujixinxiEntity qujixinxi){
       	QueryWrapper<QujixinxiEntity> ew = new QueryWrapper<QujixinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( qujixinxi, "qujixinxi"));
        return R.ok().put("data", qujixinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(QujixinxiEntity qujixinxi){
        QueryWrapper< QujixinxiEntity> ew = new QueryWrapper< QujixinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( qujixinxi, "qujixinxi"));
		QujixinxiView qujixinxiView =  qujixinxiService.selectView(ew);
		return R.ok("查询取机信息成功").put("data", qujixinxiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        QujixinxiEntity qujixinxi = qujixinxiService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(qujixinxi,deSens);
        return R.ok().put("data", qujixinxi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        QujixinxiEntity qujixinxi = qujixinxiService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(qujixinxi,deSens);
        return R.ok().put("data", qujixinxi);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增取机信息")
    public R save(@RequestBody QujixinxiEntity qujixinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(qujixinxi);
        qujixinxiService.save(qujixinxi);
        return R.ok().put("data",qujixinxi.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增取机信息")
    @RequestMapping("/add")
    public R add(@RequestBody QujixinxiEntity qujixinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(qujixinxi);
        qujixinxiService.save(qujixinxi);
        return R.ok().put("data",qujixinxi.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改取机信息")
    public R update(@RequestBody QujixinxiEntity qujixinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(qujixinxi);
        //全部更新
        qujixinxiService.updateById(qujixinxi);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除取机信息")
    public R delete(@RequestBody Long[] ids){
        qujixinxiService.removeBatchByIds(Arrays.asList(ids));
        return R.ok();
    }





    // hasAlipay:否




}
