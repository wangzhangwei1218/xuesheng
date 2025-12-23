/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3306
 Source Schema         : xsxk

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 13/05/2025 00:26:58
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'admin', 'admin', '管理员', 'http://localhost:9091/files/download/1747066149379-yyy8.jpg', 'ADMIN');

-- ----------------------------
-- Table structure for choice
-- ----------------------------
DROP TABLE IF EXISTS `choice`;
CREATE TABLE `choice`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '课程名称',
  `teacher_id` int NULL DEFAULT NULL COMMENT '授课教师',
  `student_id` int NULL DEFAULT NULL COMMENT '选课学生',
  `course_id` int NULL DEFAULT NULL COMMENT '课程ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 58 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '选课信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of choice
-- ----------------------------
INSERT INTO `choice` VALUES (5, 'Java基础', 3, 2, 2);
INSERT INTO `choice` VALUES (6, 'python基础', 6, 2, 1);
INSERT INTO `choice` VALUES (9, '数据结构', 3, 4, 4);
INSERT INTO `choice` VALUES (11, 'python基础', 6, 4, 1);
INSERT INTO `choice` VALUES (12, 'Java基础', 3, 4, 2);
INSERT INTO `choice` VALUES (13, '高等数学', 6, 1, 5);
INSERT INTO `choice` VALUES (14, '大学英语', 8, 1, 6);
INSERT INTO `choice` VALUES (15, '操作系统', 9, 1, 7);
INSERT INTO `choice` VALUES (16, '计算机网络', 9, 1, 8);
INSERT INTO `choice` VALUES (17, '软件工程', 3, 1, 9);
INSERT INTO `choice` VALUES (18, '高等数学', 6, 2, 5);
INSERT INTO `choice` VALUES (19, '大学英语', 8, 2, 6);
INSERT INTO `choice` VALUES (20, '操作系统', 9, 2, 7);
INSERT INTO `choice` VALUES (21, '计算机网络', 9, 3, 8);
INSERT INTO `choice` VALUES (22, '软件工程', 3, 3, 9);
INSERT INTO `choice` VALUES (23, '高等数学', 6, 3, 5);
INSERT INTO `choice` VALUES (24, '大学英语', 8, 3, 6);
INSERT INTO `choice` VALUES (25, '操作系统', 9, 4, 7);
INSERT INTO `choice` VALUES (26, '计算机网络', 9, 5, 8);
INSERT INTO `choice` VALUES (27, '软件工程', 3, 5, 9);
INSERT INTO `choice` VALUES (28, '高等数学', 6, 5, 5);
INSERT INTO `choice` VALUES (29, '大学英语', 8, 6, 6);
INSERT INTO `choice` VALUES (30, '操作系统', 9, 6, 7);
INSERT INTO `choice` VALUES (31, '计算机网络', 9, 7, 8);
INSERT INTO `choice` VALUES (32, 'Java基础', 3, 7, 2);
INSERT INTO `choice` VALUES (33, 'python基础', 6, 8, 1);
INSERT INTO `choice` VALUES (34, '数据结构', 3, 8, 4);
INSERT INTO `choice` VALUES (35, '高等数学', 6, 9, 5);
INSERT INTO `choice` VALUES (36, '大学英语', 8, 10, 6);
INSERT INTO `choice` VALUES (37, '操作系统', 9, 11, 7);
INSERT INTO `choice` VALUES (38, '计算机网络', 9, 12, 8);
INSERT INTO `choice` VALUES (39, '软件工程', 3, 13, 9);
INSERT INTO `choice` VALUES (40, 'Java基础', 3, 14, 2);
INSERT INTO `choice` VALUES (41, 'python基础', 6, 15, 1);
INSERT INTO `choice` VALUES (42, '数据结构', 3, 16, 4);
INSERT INTO `choice` VALUES (43, '计算机视觉', 10, 1, 10);
INSERT INTO `choice` VALUES (44, '机器学习', 10, 2, 11);
INSERT INTO `choice` VALUES (45, '深度学习', 10, 3, 12);
INSERT INTO `choice` VALUES (46, '人工智能导论', 10, 4, 13);
INSERT INTO `choice` VALUES (47, '计算机视觉', 10, 5, 10);
INSERT INTO `choice` VALUES (48, '机器学习', 10, 6, 11);
INSERT INTO `choice` VALUES (49, '深度学习', 10, 7, 12);
INSERT INTO `choice` VALUES (50, '马克思主义哲学', 4, 17, 14);
INSERT INTO `choice` VALUES (51, '政治经济学', 4, 18, 15);
INSERT INTO `choice` VALUES (52, '马克思主义哲学', 4, 19, 14);
INSERT INTO `choice` VALUES (53, '政治经济学', 4, 20, 15);
INSERT INTO `choice` VALUES (55, 'C语言', 4, 2, 3);
INSERT INTO `choice` VALUES (56, '数据结构', 3, 2, 4);
INSERT INTO `choice` VALUES (57, '计算机网络', 9, 2, 8);

-- ----------------------------
-- Table structure for college
-- ----------------------------
DROP TABLE IF EXISTS `college`;
CREATE TABLE `college`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '学院名称',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '学院描述',
  `score` int NULL DEFAULT NULL COMMENT '最低学分',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '学院信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of college
-- ----------------------------
INSERT INTO `college` VALUES (1, '物联网与人工智能学院', '这是物联网与人工智能学院，牛逼', 30);
INSERT INTO `college` VALUES (2, '数字产业学院', '这是数字学院，厉害厉害', 40);
INSERT INTO `college` VALUES (6, '马克思主义学院', '这是马克思主义学院，牛逼plus', 30);
INSERT INTO `college` VALUES (7, '软件学院', '牛逼plus', 40);
INSERT INTO `college` VALUES (8, '电子信息学院', '电子信息学院是培养电子信息工程人才的学院', 35);
INSERT INTO `college` VALUES (9, '数学学院', '数学学院是培养数学理论和应用人才的学院', 35);
INSERT INTO `college` VALUES (10, '物理学院', '物理学院是培养物理学相关领域人才的学院', 35);
INSERT INTO `college` VALUES (11, '化学学院', '化学学院是培养化学和材料科学人才的学院', 35);

-- ----------------------------
-- Table structure for course
-- ----------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '课程名称',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '课程介绍',
  `score` int NULL DEFAULT NULL COMMENT '课程学分',
  `teacher_id` int NULL DEFAULT NULL COMMENT '授课教师',
  `num` int NULL DEFAULT NULL COMMENT '开班人数',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '上课时间',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '上课地点',
  `college_id` int NULL DEFAULT NULL COMMENT '所属学院',
  `already_num` int NULL DEFAULT 0 COMMENT '已选人数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '课程信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of course
-- ----------------------------
INSERT INTO `course` VALUES (1, 'python基础', '学习python基础，夯实基础。', 3, 6, 31, '周二第四大节', '2B202', 7, 5);
INSERT INTO `course` VALUES (2, 'Java基础', '学习Java基础，为项目开发打好基础。', 3, 3, 30, '周三第四大节', '3B303', 7, 5);
INSERT INTO `course` VALUES (3, 'C语言', '学习C语言', 3, 4, 40, '周五第一大节', '4B404', 7, 1);
INSERT INTO `course` VALUES (4, '数据结构', '这是数据结构', 4, 3, 40, '周二第三大节', '2B203', 7, 4);
INSERT INTO `course` VALUES (5, '高等数学', '学习微积分、线性代数等数学知识', 4, 6, 60, '周一第一大节', '1A101', 9, 5);
INSERT INTO `course` VALUES (6, '大学英语', '提高英语听说读写能力', 3, 8, 50, '周四第二大节', '2A202', 7, 5);
INSERT INTO `course` VALUES (7, '操作系统', '学习操作系统原理和实现', 4, 9, 40, '周三第三大节', '3B303', 7, 5);
INSERT INTO `course` VALUES (8, '计算机网络', '学习计算机网络基础知识和协议', 4, 9, 40, '周五第二大节', '3B304', 7, 6);
INSERT INTO `course` VALUES (9, '软件工程', '掌握软件开发流程和方法', 3, 3, 35, '周二第一大节', '3B305', 7, 5);
INSERT INTO `course` VALUES (10, '计算机视觉', '学习图像处理和视觉算法', 4, 10, 30, '周一第四大节', '1A102', 1, 2);
INSERT INTO `course` VALUES (11, '机器学习', '学习机器学习算法和应用', 4, 10, 35, '周三第一大节', '1A103', 1, 2);
INSERT INTO `course` VALUES (12, '深度学习', '学习神经网络和深度学习技术', 4, 10, 30, '周四第四大节', '1A104', 1, 2);
INSERT INTO `course` VALUES (13, '人工智能导论', '了解人工智能基本概念和应用', 3, 10, 45, '周二第二大节', '1A105', 1, 1);
INSERT INTO `course` VALUES (14, '马克思主义哲学', '学习马克思主义哲学理论', 3, 4, 40, '周一第三大节', '6A101', 6, 2);
INSERT INTO `course` VALUES (15, '政治经济学', '学习政治经济学基本原理', 3, 4, 40, '周五第三大节', '6A102', 6, 2);

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '公告内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公告信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '关于最新选课通知', '选课快要开始了，大家请及时选课，注意自己的学分，过时不候', '2024-07-30 17:20:59');
INSERT INTO `notice` VALUES (2, '学校关于选课作弊的通告', '选课奔着公平公正原则，大家切勿利用任何方式作弊，一旦发现，记过处理。', '2024-07-30 17:21:17');
INSERT INTO `notice` VALUES (3, '最新选课管理系统上线啦！', '最新版选课管理系统经过内测，完美上线！好开森！！', '2024-07-30 17:21:34');
INSERT INTO `notice` VALUES (4, '关于增加部分课程的通知', '根据教学需要，本学期新增加了多门课程，欢迎同学们选修', '2024-08-01 09:15:23');
INSERT INTO `notice` VALUES (5, '关于学分要求的说明', '各学院的学生需要满足最低学分要求才能毕业，请合理安排选课', '2024-08-02 10:30:45');
INSERT INTO `notice` VALUES (6, '选课系统维护通知', '选课系统将于本周日进行维护升级，维护时间为8小时，请提前做好选课安排', '2024-08-05 14:20:18');

-- ----------------------------
-- Table structure for speciality
-- ----------------------------
DROP TABLE IF EXISTS `speciality`;
CREATE TABLE `speciality`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '专业名称',
  `college_id` int NULL DEFAULT NULL COMMENT '学院ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '专业信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of speciality
-- ----------------------------
INSERT INTO `speciality` VALUES (1, '计算机网络技术', 7);
INSERT INTO `speciality` VALUES (2, '高等数学', 7);
INSERT INTO `speciality` VALUES (4, '马克思主义哲学', 6);
INSERT INTO `speciality` VALUES (5, '软件工程', 7);
INSERT INTO `speciality` VALUES (6, '数据科学与大数据技术', 7);
INSERT INTO `speciality` VALUES (7, '人工智能', 1);
INSERT INTO `speciality` VALUES (8, '物联网工程', 1);
INSERT INTO `speciality` VALUES (9, '电子信息工程', 8);
INSERT INTO `speciality` VALUES (10, '通信工程', 8);
INSERT INTO `speciality` VALUES (11, '数学与应用数学', 9);
INSERT INTO `speciality` VALUES (12, '统计学', 9);
INSERT INTO `speciality` VALUES (13, '物理学', 10);
INSERT INTO `speciality` VALUES (14, '应用物理学', 10);
INSERT INTO `speciality` VALUES (15, '化学', 11);
INSERT INTO `speciality` VALUES (16, '材料科学与工程', 11);

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '性别',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '学号',
  `college_id` int NULL DEFAULT NULL COMMENT '学院ID',
  `score` int NULL DEFAULT NULL COMMENT '学分',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '学生信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES (1, 'user', '123456', '张三', 'STUDENT', '男', '10000', 1, 22, 'http://localhost:9091/files/download/1722324698822-柴犬.jpeg');
INSERT INTO `student` VALUES (2, 'lisi', '123456', '李四', 'STUDENT', '男', '10001', 7, 32, 'http://localhost:9091/files/download/1747049299670-7744oo-C.jpg');
INSERT INTO `student` VALUES (3, 'wangwu', '123456', '王五', 'STUDENT', '男', '10002', 7, 18, 'http://localhost:9091/files/download/1747049308671-000223ctxlcapejmuyf6aj.png');
INSERT INTO `student` VALUES (4, 'zhaoliu', '123456', '赵六', 'STUDENT', '女', '10003', 7, 17, 'http://localhost:9091/files/download/1747049313958-777P-C.j.jfif');
INSERT INTO `student` VALUES (5, 'sunqi', '123456', '孙七', 'STUDENT', '女', '10004', 7, 15, 'http://localhost:9091/files/download/1747049319916-6808.png');
INSERT INTO `student` VALUES (6, 'zhouba', '123456', '周八', 'STUDENT', '男', '10005', 7, 11, 'http://localhost:9091/files/download/1747049331211-lllasIP-C.jpg');
INSERT INTO `student` VALUES (7, 'wujiu', '123456', '吴九', 'STUDENT', '女', '10006', 7, 11, 'http://localhost:9091/files/download/1747049336161-u=1717047642,214834878&fm=253&gp=0.jpg');
INSERT INTO `student` VALUES (8, 'zhengshi', '123456', '郑十', 'STUDENT', '男', '10007', 7, 7, 'http://localhost:9091/files/download/1747049341369-01bbd85b05365aa801209a85fdb8f3.png@2o.png');
INSERT INTO `student` VALUES (9, 'qianyi', '123456', '钱一', 'STUDENT', '女', '10008', 9, 4, 'http://localhost:9091/files/download/1747049347272-uuuP-C.jpg');
INSERT INTO `student` VALUES (10, 'suner', '123456', '孙二', 'STUDENT', '男', '10009', 9, 3, 'http://localhost:9091/files/download/1747049353381-u=3570277888,3393481227&fm=253&gp=0.jpg');
INSERT INTO `student` VALUES (11, 'zhousi', '123456', '周四', 'STUDENT', '女', '10010', 9, 4, NULL);
INSERT INTO `student` VALUES (12, 'wusan', '123456', '吴三', 'STUDENT', '男', '10011', 9, 4, NULL);
INSERT INTO `student` VALUES (13, 'huangwu', '123456', '黄五', 'STUDENT', '女', '10012', 8, 3, NULL);
INSERT INTO `student` VALUES (14, 'gaoqi', '123456', '高七', 'STUDENT', '男', '10013', 8, 3, NULL);
INSERT INTO `student` VALUES (15, 'zhangliu', '123456', '张六', 'STUDENT', '女', '10014', 8, 3, NULL);
INSERT INTO `student` VALUES (16, 'chener', '123456', '陈二', 'STUDENT', '男', '10015', 8, 4, NULL);
INSERT INTO `student` VALUES (17, 'liba', '123456', '李八', 'STUDENT', '女', '10016', 6, 3, NULL);
INSERT INTO `student` VALUES (18, 'qianjiu', '123456', '钱九', 'STUDENT', '男', '10017', 6, 3, NULL);
INSERT INTO `student` VALUES (19, 'huoshi', '123456', '霍十', 'STUDENT', '女', '10018', 6, 3, NULL);
INSERT INTO `student` VALUES (20, 'hansan', '123456', '韩三', 'STUDENT', '男', '10019', 6, 3, NULL);
INSERT INTO `student` VALUES (21, 'xiaosi', '123456', '肖四', 'STUDENT', '女', '10020', 1, 0, NULL);
INSERT INTO `student` VALUES (22, 'tangwu', '123456', '唐五', 'STUDENT', '男', '10021', 1, 0, NULL);
INSERT INTO `student` VALUES (23, 'liuqi', '123456', '刘七', 'STUDENT', '女', '10022', 1, 0, NULL);
INSERT INTO `student` VALUES (24, 'chenba', '123456', '陈八', 'STUDENT', '男', '10023', 1, 0, NULL);
INSERT INTO `student` VALUES (25, 'houjiu', '123456', '侯九', 'STUDENT', '女', '10024', 10, 0, NULL);
INSERT INTO `student` VALUES (26, 'maoshi', '123456', '毛十', 'STUDENT', '男', '10025', 10, 0, NULL);
INSERT INTO `student` VALUES (27, 'yangyi', '123456', '杨一', 'STUDENT', '女', '10026', 10, 0, NULL);
INSERT INTO `student` VALUES (28, 'fanwu', '123456', '范五', 'STUDENT', '男', '10027', 11, 0, NULL);
INSERT INTO `student` VALUES (29, 'songqi', '123456', '宋七', 'STUDENT', '女', '10028', 11, 0, NULL);
INSERT INTO `student` VALUES (30, 'yangliu', '123456', '杨六', 'STUDENT', '男', '10029', 11, 0, NULL);

-- ----------------------------
-- Table structure for teacher
-- ----------------------------
DROP TABLE IF EXISTS `teacher`;
CREATE TABLE `teacher`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '性别',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '职称',
  `speciality_id` int NULL DEFAULT NULL COMMENT '专业ID',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '教师信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of teacher
-- ----------------------------
INSERT INTO `teacher` VALUES (3, 'feng', '123456', '冯老师', '男', '教授', 1, 'TEACHER', 'http://localhost:9091/files/download/1722322696451-柴犬.jpeg');
INSERT INTO `teacher` VALUES (4, 'zuo', '123456', '作老师', '男', '副教授', 4, 'TEACHER', 'http://localhost:9091/files/download/1722323069575-柯基.jpeg');
INSERT INTO `teacher` VALUES (6, 'qin', '123456', '钦老师', '女', '副教授', 2, 'TEACHER', 'http://localhost:9091/files/download/1722323075913-拉布拉多.jpeg');
INSERT INTO `teacher` VALUES (7, 'liu', '123456', '刘老师', '男', '讲师', 5, 'TEACHER', 'http://localhost:9091/files/download/1747049287903-20200604120111_RLfxm.png');
INSERT INTO `teacher` VALUES (8, 'zhao', '123456', '赵老师', '女', '教授', 6, 'TEACHER', 'http://localhost:9091/files/download/1747049292968-20200604120113_NKMuv.jpg');
INSERT INTO `teacher` VALUES (9, 'chen', '123456', '陈老师', '男', '副教授', 5, 'TEACHER', NULL);
INSERT INTO `teacher` VALUES (10, 'zhang', '123456', '张老师', '男', '教授', 7, 'TEACHER', NULL);
INSERT INTO `teacher` VALUES (11, 'li', '123456', '李老师', '女', '副教授', 8, 'TEACHER', NULL);
INSERT INTO `teacher` VALUES (12, 'wang', '123456', '王老师', '男', '讲师', 9, 'TEACHER', NULL);
INSERT INTO `teacher` VALUES (13, 'zhou', '123456', '周老师', '女', '教授', 10, 'TEACHER', NULL);
INSERT INTO `teacher` VALUES (14, 'sun', '123456', '孙老师', '男', '副教授', 11, 'TEACHER', NULL);
INSERT INTO `teacher` VALUES (15, 'wu', '123456', '吴老师', '女', '讲师', 12, 'TEACHER', NULL);

SET FOREIGN_KEY_CHECKS = 1;
