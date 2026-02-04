# 数据库设计

## 用户表

需要存储用户的相关信息，包括：

1. ID
2. 用户名
3. 昵称
4. 密码（加盐哈希）
5. 出生日期
6. 性别
7. 邮箱
8. 手机号
9. 注册时间
10. 角色（用户/管理员/被封禁）
11. 个性签名

**SQL**

```postgresql
CREATE TABLE users
(
    id          BIGSERIAL PRIMARY KEY,
    account     VARCHAR(50)              NOT NULL UNIQUE,
    nickname    VARCHAR(50)              NOT NULL DEFAULT '初始用户',
    password    VARCHAR(255)             NOT NULL,
    birth_date  DATE                              DEFAULT NULL,
    gender      VARCHAR(10) CHECK (gender IN ('male', 'female', 'other')),
    email       VARCHAR(100)             NOT NULL UNIQUE,
    phone       VARCHAR(20) UNIQUE,
    role        VARCHAR(20)              NOT NULL DEFAULT 'user'
        CHECK (role IN ('user', 'admin', 'banned')),
    signature   TEXT,

    create_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    update_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    is_delete   INT                      NOT NULL DEFAULT 0,

    -- 复合索引：常用于按注册时间排序查询
    INDEX       idx_registered_role(create_time, role),

    -- 用于年龄范围查询
    INDEX       idx_birth_date(birth_date),

    -- 用于模糊搜索用户名和昵称
    INDEX       idx_account_nickname(account, nickname)
);
COMMENT ON COLUMN users.password IS '加盐哈希值（MD5）';
```