-- ----------------------------
-- 饮食记录模块菜单（RuoYi-Vue3 动态路由）
-- ----------------------------
delete from sys_role_menu where menu_id between 2000 and 2099;
delete from sys_menu where menu_id between 2000 and 2099;

-- 目录
insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2000, '饮食记录', 0, 5, 'foodrecord', null, '', 'FoodRecord', 1, 0, 'M', '0', '0', '', 'date', 'admin', sysdate(), '', null, '饮食记录目录');

-- 页面菜单
insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2001, '仪表盘', 2000, 1, 'dashboard', 'foodrecord/DashboardView', '', 'FoodDashboard', 1, 0, 'C', '0', '0', 'foodrecord:dashboard:list', 'dashboard', 'admin', sysdate(), '', null, '饮食记录仪表盘');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2002, '饮食列表', 2000, 2, 'foods', 'foodrecord/FoodListView', '', 'FoodList', 1, 0, 'C', '0', '0', 'foodrecord:food:list', 'list', 'admin', sysdate(), '', null, '饮食列表菜单');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2003, '饮食记录', 2000, 3, 'records', 'foodrecord/RecordListView', '', 'RecordList', 1, 0, 'C', '0', '0', 'foodrecord:record:list', 'date', 'admin', sysdate(), '', null, '饮食记录菜单');

-- 隐藏路由：新增/修改/详情/快速记录
insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2004, '新增饮食', 2000, 4, 'foods/new', 'foodrecord/FoodFormView', '', 'FoodCreate', 1, 0, 'C', '1', '0', 'foodrecord:food:add', '#', 'admin', sysdate(), '', null, '新增饮食');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2005, '修改饮食', 2000, 5, 'foods/:id/edit', 'foodrecord/FoodFormView', '', 'FoodEdit', 1, 0, 'C', '1', '0', 'foodrecord:food:edit', '#', 'admin', sysdate(), '', null, '修改饮食');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2006, '饮食详情', 2000, 6, 'foods/:id', 'foodrecord/FoodDetailView', '', 'FoodDetail', 1, 0, 'C', '1', '0', 'foodrecord:food:query', '#', 'admin', sysdate(), '', null, '饮食详情');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2007, '新增饮食记录', 2000, 7, 'records/new', 'foodrecord/RecordFormView', '', 'RecordCreate', 1, 0, 'C', '1', '0', 'foodrecord:record:add', '#', 'admin', sysdate(), '', null, '新增饮食记录');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2008, '修改饮食记录', 2000, 8, 'records/:id/edit', 'foodrecord/RecordFormView', '', 'RecordEdit', 1, 0, 'C', '1', '0', 'foodrecord:record:edit', '#', 'admin', sysdate(), '', null, '修改饮食记录');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2009, '饮食记录详情', 2000, 9, 'records/:id', 'foodrecord/RecordDetailView', '', 'RecordDetail', 1, 0, 'C', '1', '0', 'foodrecord:record:query', '#', 'admin', sysdate(), '', null, '饮食记录详情');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2010, '快速记录', 2000, 4, 'records/quick', 'foodrecord/RecordQuickView', '', 'RecordQuick', 1, 0, 'C', '0', '0', 'foodrecord:record:add', 'time', 'admin', sysdate(), '', null, '快速记录');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2011, '饮食回顾', 2000, 5, 'review', 'foodrecord/ReviewView', '', 'FoodReview', 1, 0, 'C', '0', '0', 'foodrecord:record:list', 'date-range', 'admin', sysdate(), '', null, '饮食回顾菜单');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2012, '饮食回顾详情', 2000, 6, 'review/:date', 'foodrecord/ReviewDayView', '', 'FoodReviewDay', 1, 0, 'C', '1', '0', 'foodrecord:record:list', '#', 'admin', sysdate(), '', null, '饮食回顾当日详情');

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2013, '个人中心', 2000, 7, 'profile', 'system/user/profile/index', '', 'FoodProfile', 1, 0, 'C', '1', '0', '', 'user', 'admin', sysdate(), '', null, '个人中心（资料与修改密码，隐藏路由）');

-- 普通角色授权
insert into sys_role_menu (role_id, menu_id)
select 2, menu_id from sys_menu where menu_id between 2000 and 2014;

-- 自定义字段页面菜单（隐藏路由，通过饮食列表页按钮进入）
delete from sys_role_menu where menu_id = 2014;
delete from sys_menu where menu_id = 2014;

insert into sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, route_name, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values (2014, '自定义字段', 2000, 8, 'foods/fields', 'foodrecord/FoodFieldConfigView', '', 'FoodFieldConfig', 1, 0, 'C', '1', '0', 'foodrecord:field:list', 'edit', 'admin', sysdate(), '', null, '饮食列表自定义字段配置');
