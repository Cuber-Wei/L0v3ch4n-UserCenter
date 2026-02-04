\c user_center_db;
CREATE TABLE users
(
    id          BIGSERIAL PRIMARY KEY,                                               -- 用户id
    account     VARCHAR(50)              NOT NULL UNIQUE,                            -- 用户名
    nickname    VARCHAR(50)              NOT NULL DEFAULT '初始用户',                --昵称
    password    VARCHAR(255)             NOT NULL,                                   -- 加盐哈希值（MD5）
    birth_date  DATE                              DEFAULT NULL,                      -- 出生日期
    gender      VARCHAR(10) CHECK (gender IN ('male', 'female', 'other')),           -- 性别
    email       VARCHAR(100)             NOT NULL UNIQUE,                            -- 邮箱
    phone       VARCHAR(20)                       DEFAULT NULL,                      -- 手机号
    role        VARCHAR(20)              NOT NULL DEFAULT 'user'                     -- 角色
        CHECK (role IN ('user', 'admin', 'banned')),
    signature   TEXT                              DEFAULT '这个人很懒，什么也没留下', -- 个性签名

    create_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),                     -- 创建时间
    update_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),                     -- 更新时间
    is_delete   INT                      NOT NULL DEFAULT 0                          -- 软删除标记
);
-- 创建索引（在表创建后）
-- 复合索引：常用于按注册时间排序查询
CREATE INDEX idx_users_registered_role ON users (create_time, role);
-- 部分索引：快速查询活跃管理员
CREATE INDEX idx_users_active_admins ON users (role) WHERE role = 'admin';
-- 用于年龄范围查询
CREATE INDEX idx_users_birth_date ON users (birth_date);
-- 用于模糊搜索用户名和昵称
CREATE INDEX idx_users_account_nickname ON users (account, nickname);
-- 创建表达式索引（如需要不区分大小写搜索）
CREATE INDEX idx_users_lower_account ON users (LOWER(account));
CREATE INDEX idx_users_lower_email ON users (LOWER(email));
-- 添加注释
COMMENT ON TABLE users IS '用户信息表';
COMMENT ON COLUMN users.id IS '用户唯一标识';
COMMENT ON COLUMN users.account IS '用户名（唯一）';
COMMENT ON COLUMN users.nickname IS '昵称';
COMMENT ON COLUMN users.password IS '加盐哈希值（MD5）';
COMMENT ON COLUMN users.birth_date IS '出生日期';
COMMENT ON COLUMN users.gender IS '性别：male/female/other';
COMMENT ON COLUMN users.email IS '邮箱地址（唯一）';
COMMENT ON COLUMN users.phone IS '手机号码';
COMMENT ON COLUMN users.role IS '角色：user/admin/banned';
COMMENT ON COLUMN users.signature IS '个性签名';
COMMENT ON COLUMN users.create_time IS '注册时间（带时区）';
COMMENT ON COLUMN users.update_time IS '更新时间（带时区）';
COMMENT ON COLUMN users.is_delete IS '软删除标记';

-- 初始化管理员角色
INSERT INTO users (account, nickname, password, birth_date, gender, email, phone, role)
VALUES ('L0v3ch4n', 'L0v3ch4n', '2dea76c10c63f5fd1d236e6a5578a68e', '2004-06-01', 'male', 'lovechan@nuaa.edu.cn',
        '18200000000', 'admin');