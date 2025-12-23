package com.example.controller;

import cn.hutool.core.io.FileUtil;
import com.example.common.Result;
import jakarta.servlet.ServletOutputStream;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;


/**
 * 文件相关操作接口
 */
@RestController
@RequestMapping("/files")
public class FileController {

    // 使用绝对路径或相对路径
private static final String filePath = "E:/桌面/IDEA/java project/学生选课系统/源码/xsxk/files/";




    @Value("${fileBaseUrl}")
    private String fileBaseUrl;

    /**
     * 文件上传
     */
    @PostMapping("/upload")
    public Result upload(MultipartFile file) {
        // 定义文件的唯一标识
        String fileName = System.currentTimeMillis() + "-" + file.getOriginalFilename();
        // 拼接完整的文件存储路径
        String realFilePath = filePath.endsWith(File.separator) ? filePath + fileName : filePath + File.separator + fileName;
        try {
            if (!FileUtil.isDirectory(filePath)) {
                FileUtil.mkdir(filePath);
            }
            FileUtil.writeBytes(file.getBytes(), realFilePath);
        } catch (IOException e) {
            System.out.println("文件上传错误: " + e.getMessage());
            return Result.error("上传失败");
        }
        String url = fileBaseUrl + "/files/download/" + fileName;
        return Result.success(url);
    }

    /**
     * 文件下载
     */
    @GetMapping("/download/{fileName}")
    public void download(@PathVariable String fileName, HttpServletResponse response) {
        // 设置下载文件http响应头
        try {
            response.setHeader("Content-Disposition", "attachment;filename=" + URLEncoder.encode(fileName, StandardCharsets.UTF_8));
        } catch (Exception e) {
            System.out.println("编码失败: " + e.getMessage());
            return;
        }

        // 构造完整路径
        String realFilePath = filePath.endsWith(File.separator) ? filePath + fileName : filePath + File.separator + fileName;
        File file = new File(realFilePath);

//        // 调试输出
//        System.out.println("尝试读取文件路径: " + realFilePath);
//        System.out.println("文件是否存在: " + file.exists());
//        System.out.println("文件是否可读: " + file.canRead());

        if (!file.exists()) {
            try {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("文件不存在");
            } catch (IOException e) {
                System.out.println("响应错误: " + e.getMessage());
            }
            return;
        }

        try {
            byte[] bytes = FileUtil.readBytes(realFilePath);
            ServletOutputStream os = response.getOutputStream();
            os.write(bytes);
            os.flush();
            os.close();
        } catch (IOException e) {
            System.out.println("文件下载失败: " + e.getMessage());
            try {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("下载失败");
            } catch (IOException ioException) {
                System.out.println("响应错误: " + ioException.getMessage());
            }
        }
    }
}
