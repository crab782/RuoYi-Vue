-- ----------------------------
-- 饮食记录业务表（在 ry-vue 库中，按 sys_user.user_id 隔离数据）
-- ----------------------------
create table if not exists foodrecord_food (
  id          bigint       not null auto_increment comment '主键ID',
  user_id     bigint       not null                comment '所属用户ID（sys_user.user_id）',
  name        varchar(50)  not null                comment '饮食名称',
  type        varchar(20)  not null                comment '类型：takeout=外卖，cooking=做饭',
  price       decimal(10,2) not null default 0.00  comment '价格（元）',
  carbs       decimal(8,1)  not null default 0.0   comment '碳水（克）',
  fat         decimal(8,1)  not null default 0.0   comment '脂肪（克）',
  protein     decimal(8,1)  not null default 0.0   comment '蛋白质（克）',
  calories    decimal(8,1)  not null default 0.0   comment '热量（千卡）',
  custom_data text         null                 comment 'custom fields value (JSON)',
  create_by   varchar(64)  default ''              comment '创建者',
  create_time datetime     default current_timestamp comment '创建时间',
  update_by   varchar(64)  default ''              comment '更新者',
  update_time datetime     default current_timestamp on update current_timestamp comment '更新时间',
  primary key (id),
  key idx_foodrecord_food_user (user_id),
  key idx_foodrecord_food_user_name (user_id, name)
) engine=InnoDB default charset=utf8mb4 comment='饮食记录-饮食表';

create table if not exists foodrecord_record (
  id          bigint        not null auto_increment comment '主键ID',
  user_id     bigint        not null                comment '所属用户ID（sys_user.user_id）',
  food_id     bigint        not null                comment '饮食ID',
  food_name   varchar(50)   not null                comment '饮食名称快照',
  amount      decimal(10,2) not null default 0.00   comment '金额（元）',
  record_date date          not null                comment '记录日期',
  meal_period varchar(20)   not null                comment '时段：breakfast/lunch/dinner/lateNight',
  create_by   varchar(64)   default ''              comment '创建者',
  create_time datetime      default current_timestamp comment '创建时间',
  update_by   varchar(64)   default ''              comment '更新者',
  update_time datetime      default current_timestamp on update current_timestamp comment '更新时间',
  primary key (id),
  key idx_foodrecord_record_user_date (user_id, record_date),
  key idx_foodrecord_record_food (food_id),
  key idx_foodrecord_record_user_food (user_id, food_id)
) engine=InnoDB default charset=utf8mb4 comment='饮食记录-记录表';

-- ----------------------------
-- 关闭登录验证码（登录页不显示，后端不校验验证码）
-- ----------------------------
update sys_config set config_value = 'false' where config_key = 'sys.account.captchaEnabled';

-- ----------------------------
-- 忽略并隐藏 RuoYi 原有业务菜单（后端接口与代码保留，仅侧边栏不展示）
-- ----------------------------
update sys_menu set visible = '1' where menu_id in (1, 2, 3, 4);

-- ----------------------------
-- food custom fields definition
-- ----------------------------
create table if not exists foodrecord_food_field (
  id          bigint        not null auto_increment comment 'field id',
  user_id     bigint        not null                comment 'user id',
  field_key   varchar(50)   not null                comment 'field key',
  field_name  varchar(50)   not null                comment 'field name',
  field_type  varchar(20)   not null default 'text' comment 'text/textarea/number/date/select',
  required    tinyint(1)    not null default 0      comment 'required 0/1',
  options     varchar(1000) default null            comment 'select options comma separated',
  sort_order  int           not null default 0      comment 'sort order',
  status      char(1)       not null default '0'    comment '0 enabled 1 disabled',
  create_by   varchar(64)   default ''              comment 'create by',
  create_time datetime      default current_timestamp comment 'create time',
  update_by   varchar(64)   default ''              comment 'update by',
  update_time datetime      default current_timestamp on update current_timestamp comment 'update time',
  primary key (id),
  unique key uk_food_field_user_key (user_id, field_key),
  key idx_food_field_user_status (user_id, status)
) engine=InnoDB default charset=utf8mb4 comment='food custom field definition';