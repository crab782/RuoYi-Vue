-- ----------------------------
-- 饮食列表自定义字段（已有数据库升级脚本，执行一次即可）
-- ----------------------------

-- 饮食表增加自定义字段值列（JSON）
alter table foodrecord_food
  add column custom_data text null comment '自定义字段值（JSON）' after calories;

-- 饮食列表自定义字段定义表
create table if not exists foodrecord_food_field (
  id          bigint       not null auto_increment comment '字段ID',
  user_id     bigint       not null                comment '所属用户ID',
  field_key   varchar(50)  not null                comment '字段标识（同一用户内唯一）',
  field_name  varchar(50)  not null                comment '字段名称',
  field_type  varchar(20)  not null default 'text' comment '字段类型：text/textarea/number/date/select',
  required    tinyint(1)   not null default 0      comment '是否必填：0否 1是',
  options     varchar(1000) default null           comment '下拉选项，逗号分隔',
  sort_order  int          not null default 0      comment '排序',
  status      char(1)      not null default '0'    comment '状态：0启用 1关闭',
  create_by   varchar(64)  default ''              comment '创建者',
  create_time datetime     default current_timestamp comment '创建时间',
  update_by   varchar(64)  default ''              comment '更新者',
  update_time datetime     default current_timestamp on update current_timestamp comment '更新时间',
  primary key (id),
  unique key uk_food_field_user_key (user_id, field_key),
  key idx_food_field_user_status (user_id, status)
) engine=InnoDB default charset=utf8mb4 comment='饮食列表自定义字段定义';

-- 自定义字段页面菜单（隐藏路由，通过饮食列表页按钮进入）
delete from sys_role_menu where menu_id = 2014;
delete from sys_menu where menu_id = 2014;

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2014, '自定义字段', 2000, 8, 'foods/fields', 'foodrecord/FoodFieldConfigView', '', 'FoodFieldConfig', 1, 0, 'C', '1', '0', 'foodrecord:field:list', 'edit', 'admin', sysdate(), '', null, '饮食列表自定义字段配置');

insert into sys_role_menu (role_id, menu_id)
select 2, 2014 from dual
where not exists (select 1 from sys_role_menu where role_id = 2 and menu_id = 2014);
