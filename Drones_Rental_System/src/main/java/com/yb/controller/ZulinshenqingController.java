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

import com.yb.entity.ZulinshenqingEntity;
import com.yb.entity.view.ZulinshenqingView;

import com.yb.service.ZulinshenqingService;
import com.yb.utils.PageUtils;
import com.yb.utils.R;
import com.yb.utils.MPUtil;
import com.yb.utils.MapUtils;
import com.yb.utils.CommonUtil;
import java.io.IOException;

/**
 * 租赁申请
 * 后端接口
 * @author 
 * @email 
 * @date 2025-12-24 23:03:01
 */
@RestController
@RequestMapping("/zulinshenqing")
public class ZulinshenqingController {
    @Autowired
    private ZulinshenqingService zulinshenqingService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ZulinshenqingEntity zulinshenqing,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			zulinshenqing.setShangjiazhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yonghu")) {
			zulinshenqing.setZhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        QueryWrapper<ZulinshenqingEntity> ew = new QueryWrapper<ZulinshenqingEntity>();


        //查询结果
		PageUtils page = zulinshenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, zulinshenqing), params), params));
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
    public R list(@RequestParam Map<String, Object> params,ZulinshenqingEntity zulinshenqing,
                @RequestParam(required = false) Double yajinjinestart,
                @RequestParam(required = false) Double yajinjineend,
                @RequestParam(required = false) Double zujinstart,
                @RequestParam(required = false) Double zujinend,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date shenqingshijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date shenqingshijianend,
                @RequestParam(required = false) Double zulinshuliangstart,
                @RequestParam(required = false) Double zulinshuliangend,
		HttpServletRequest request){
        //设置查询条件
        QueryWrapper<ZulinshenqingEntity> ew = new QueryWrapper<ZulinshenqingEntity>();
        if(yajinjinestart!=null) ew.ge("yajinjine", yajinjinestart);
        if(yajinjineend!=null) ew.le("yajinjine", yajinjineend);
        if(zujinstart!=null) ew.ge("zujin", zujinstart);
        if(zujinend!=null) ew.le("zujin", zujinend);
        if(shenqingshijianstart!=null) ew.ge("shenqingshijian", shenqingshijianstart);
        if(shenqingshijianend!=null) ew.le("shenqingshijian", shenqingshijianend);
        if(zulinshuliangstart!=null) ew.ge("zulinshuliang", zulinshuliangstart);
        if(zulinshuliangend!=null) ew.le("zulinshuliang", zulinshuliangend);

        //查询结果
		PageUtils page = zulinshenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, zulinshenqing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ZulinshenqingEntity zulinshenqing){
       	QueryWrapper<ZulinshenqingEntity> ew = new QueryWrapper<ZulinshenqingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( zulinshenqing, "zulinshenqing"));
        return R.ok().put("data", zulinshenqingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ZulinshenqingEntity zulinshenqing){
        QueryWrapper< ZulinshenqingEntity> ew = new QueryWrapper< ZulinshenqingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( zulinshenqing, "zulinshenqing"));
		ZulinshenqingView zulinshenqingView =  zulinshenqingService.selectView(ew);
		return R.ok("查询租赁申请成功").put("data", zulinshenqingView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ZulinshenqingEntity zulinshenqing = zulinshenqingService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(zulinshenqing,deSens);
        return R.ok().put("data", zulinshenqing);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ZulinshenqingEntity zulinshenqing = zulinshenqingService.getById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(zulinshenqing,deSens);
        return R.ok().put("data", zulinshenqing);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增租赁申请")
    public R save(@RequestBody ZulinshenqingEntity zulinshenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(zulinshenqing);
        zulinshenqingService.save(zulinshenqing);
        return R.ok().put("data",zulinshenqing.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增租赁申请")
    @RequestMapping("/add")
    public R add(@RequestBody ZulinshenqingEntity zulinshenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(zulinshenqing);
        zulinshenqingService.save(zulinshenqing);
        return R.ok().put("data",zulinshenqing.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改租赁申请")
    public R update(@RequestBody ZulinshenqingEntity zulinshenqing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(zulinshenqing);
        //全部更新
        zulinshenqingService.updateById(zulinshenqing);
        return R.ok();
    }

    /**
     * 审核
     */
    @RequestMapping("/shBatch")
    @Transactional
    @SysLog("审核租赁申请")
    public R update(@RequestBody Long[] ids, @RequestParam String sfsh, @RequestParam String shhf){
        List<ZulinshenqingEntity> list = new ArrayList<ZulinshenqingEntity>();
        for(Long id : ids) {
            ZulinshenqingEntity zulinshenqing = zulinshenqingService.getById(id);
            zulinshenqing.setSfsh(sfsh);
            zulinshenqing.setShhf(shhf);
            list.add(zulinshenqing);
        }
        zulinshenqingService.updateBatchById(list);
        return R.ok();
    }




    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除租赁申请")
    public R delete(@RequestBody Long[] ids){
        zulinshenqingService.removeBatchByIds(Arrays.asList(ids));
        return R.ok();
    }





    // hasAlipay:否




}
