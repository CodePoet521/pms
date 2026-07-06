package com.codepoet.web.controller.common;

import cn.hutool.captcha.AbstractCaptcha;
import cn.hutool.captcha.CaptchaUtil;
import com.codepoet.common.config.PmsConfig;
import com.codepoet.common.constant.CacheConstants;
import com.codepoet.common.constant.Constants;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.redis.RedisCache;
import com.codepoet.common.utils.uuid.IdUtils;
import com.codepoet.system.service.ISysConfigService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletResponse;
import java.awt.*;
import java.io.IOException;
import java.util.concurrent.TimeUnit;

/**
 * 验证码操作处理
 *
 * @author CodePoet
 */
@RestController
public class CaptchaController {
    @Autowired
    private RedisCache redisCache;

    @Autowired
    private ISysConfigService configService;

    /**
     * 生成验证码
     */
    @GetMapping("/captchaImage")
    public AjaxResult getCode(HttpServletResponse response) throws IOException {
        AjaxResult ajax = AjaxResult.success();
        boolean captchaEnabled = configService.selectCaptchaEnabled();
        ajax.put("captchaEnabled", captchaEnabled);
        if (!captchaEnabled) {
            return ajax;
        }

        // 保存验证码信息
        String uuid = IdUtils.simpleUUID();
        String verifyKey = CacheConstants.CAPTCHA_CODE_KEY + uuid;

        AbstractCaptcha captcha = null;
        // 生成验证码
        String captchaType = PmsConfig.getCaptchaType();
        Integer captchaNum = PmsConfig.getCaptchaNum();
        if ("line".equals(captchaType)) {
            captcha = CaptchaUtil.createLineCaptcha(160, 60, captchaNum, 20);
        } else if ("circle".equals(captchaType)) {
            captcha = CaptchaUtil.createCircleCaptcha(160, 60, captchaNum, 20);
        } else if ("gif".equals(captchaType)) {
            //扭曲干扰验证码
            captcha = CaptchaUtil.createGifCaptcha(160, 60, captchaNum);
        } else {
            //扭曲干扰验证码
            captcha = CaptchaUtil.createShearCaptcha(160, 60, captchaNum, 20);
        }
        captcha.setBackground(Color.LIGHT_GRAY);
        captcha.setTextAlpha(0.8f);
        //把正确的验证码放到redis
        redisCache.setCacheObject(verifyKey, captcha.getCode(), Constants.CAPTCHA_EXPIRATION, TimeUnit.MINUTES);
        ajax.put("uuid", uuid);
        ajax.put("img", captcha.getImageBase64Data());
        return ajax;
    }
}
