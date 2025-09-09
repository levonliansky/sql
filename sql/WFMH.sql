select* from wf_task wt where TASK_ORDER_NO ='250719211603069452';
select COMPLETE_TYPE, ACTION_TYPE ,FINISH_SYNC ,FIELD_SERVICE_CODE,FIELD_WORKORDER_NO ,WORKORDER_NO ,COMPLETE_TIME ,CREATE_DATE  from wf_task wt where REQUEST_NO  ='IPOI20250605863003' order by COMPLETE_TIME desc;
select *   from wf_task where REQUEST_NO   = 'CTT20250818640004';
select * from wf_task where TASK_ORDER_NO  ='250809134829418715';  110.3238390000000000   -7.8015100000000000

select* from wf_task where WORKORDER_NO  ='IN000003882' ;
select* from wf_task order by CREATE_DATE desc ;

select * from wf_task where  CREW_ID =1918 and SCHEDULE_DATE ='2025-08-09';
select * from wf_task_attr wta  where  wta.TASK_ORDER_NO = '250821150230258894';

select * from wf_workorder_attr wwa where workorder_no in ('W250819202330026664');
select * from wf_workorder_attr wwa where attr_name like '%issue%';


select wt.ACTION_TYPE , wt.* from wf_task wt where REQUEST_NO  ='QUA20250619939006' order by TASK_ORDER_NO  desc;

select * from wf_workorder ww where request_no ='CTT20250821132014';
select * from wf_workorder where WORKORDER_NO  ='WO20250611004551';
select * from wf_workorder ww where WORKORDER_NO  in(select WORKORDER_NO from wf_workorder_attr wwa where attr_name like '%InboundType%' and attr_value is not null);


select* from wfs_status ws ;  
select* from bfm_user bu where user_name='duan_ful1234';-- {bcrypt}$2a$10$j8/WT6F8b1NNOZ1Kc/M6U.TCOoAVkHwOWbjCJ2p4/4HceQOCmFFVW
select* from bfm_user bu where user_name='ruby';-- {bcrypt}$2a$10$j8/WT6F8b1NNOZ1Kc/M6U.TCOoAVkHwOWbjCJ2p4/4HceQOCmFFVW



-- 修改skip
select *from oss_wfm.wf_task_biz_inst where TASK_ORDER_NO='250704145825304392' ;
update wf_task_biz_inst set skip='Y'where BIZ_INST_ID ='250630153122104389'; 
select *from oss_wfm.wf_task_biz_inst where biz_code_name='Action Taken' ;

-- team_type为Bascamp Team，前台team management才会有crew页签
-- 新建crew后，import member，然后再去my task审核，审核完成后及可完成绑定
-- 一个crew下最多只有两个人，且一定需要有一个leader，crew每天的都会有一条数据，所以需要查看validate是否是今天
-- 有排班但是预约选不到，需要关注领地的范围，team的经纬度，订单的经纬度
-- 调度报错：1028：没有leader  1029：crew size与实际不符  1002:没有可选人  1024：超过deadline了
-- 当天时间较晚，调度失败：一般是预留15min，查看task表的task_duration和real_duration，当前时间加上预留的15min如果距离今天结束小于duration，则也会调度失败找不到可选人
select * from wfs_team_type where; 
select * from wfs_crew_infor wci where wci.CREW_CODE  like 'lianskyTerritory_CrewEvent%' ;
select * from wfs_crew_member wcm  where crew_id=2427;
select * from wfs_crew_member wcm  where user_id=1335;
select * from wfs_team_user wtu where user_id in (2265) and wtu.USER_TYPE ='C';
select * from wfs_team_user where team_id=1507; 

-- 根据单子的领地找到crew
select TERRITORY_ID   from wf_task where TASK_ORDER_NO   ='250805165705283760';
-- 查出来的userid就是crewid
select wtu.USER_ID,wtu.TEAM_ID from wfs_territory_member wtm ,wfs_team_user wtu where  wtm.TERRITORY_ID =16500 and  wtm.RELA_RESOURCE_ID =wtu.TEAM_ID and wtu.USER_TYPE ='C';
-- 查询crew有没有当天生效的，validate是今天
select * from wfs_crew_member wcm  where crew_id=1918;
-- 查询crew当天的的排班信息
select * from wf_shifts ws where user_id=1918 and team_id=1362;

INSERT INTO wfs_crew_member (MEMBER_ID,CREW_ID,USER_ID,LEADER,USER_TYPE,EFF_DATE,EXP_DATE,VALID_DATE,SP_ID,STATE,CREATE_USER,CREATE_DATE,MODIFY_USER,MODIFY_DATE) VALUES
	 ('25072499051426',1982,1645,'Y',NULL,NULL,NULL,'2025-08-25',0,'A',1,'2025-08-06 14:03:51',1,'2025-08-06 14:03:51');

select * from bfm_user where user_code like 'Ada1726498861%';
select * from bfm_user where user_id in (1676);
select * from bfm_role where role_id=20218;

select * from wfs_team wt where team_name in ('CCC_Test');  -- 1399

 select * from wf_cache_reload where  EXTEND_KEY  ='250814165305649197';
 

select * from wfs_user_infor wui where user_id='1917';
select * from wfs_territory_field wtf ;
select * from wfs_territory wt where TERRITORY_name like '%duan%' ; -- 10000006

select * from  ;
-- 领地和team的关系表
-- territory flag：P代表主领地，S代表次领地，一个team只能归属一个主领地，但可以有多个次级领地
select * from wfs_territory where TERRITORY_ID =435000;   
select * from wfs_territory_member wtm where TERRITORY_ID =435000;   -- 13500
select * from wfs_territory_member wtm where RELA_RESOURCE_ID  in (1381,1499,1507);

select* from wf_zone where zone_domain='FUL' and ZONE_LEVEL ='S' ;

select distinct cache_type from wf_cache_reload
select * from wf_cache_reload where  EXTEND_KEY  ='250814172705651387';
select * from wfs_territory wt where TERRITORY_ID =138500;  
select * from wfs_team wt where team_id  in (1381,1499,1507);


select* from wf_zone where zone_domain='FUL' and ZONE_LEVEL ='S' and ZONE_NAME like '%N11%';
-- 排班slot范围
select * from wfs_param where param_code like '%range%';

-- not done network issue为Y的原因范围配置：reason
select * from oss_wfm.wfs_lk_params where PARAM_CODE='61';
-- 40-48 networkissue为Y，其余为N：detail
select * from oss_wfm.wfs_lk_params where PARENT_PARAM_CODE='61';




-- 设备相关表
-- 设备状态（激活为A，回滚为X）
select * from wf_workorder ww where request_no='L20250721000IN';
select * from wf_customer_service wcs where WORKORDER_NO='IN000000984';
select * from wf_customer_service_attr  where WORKORDER_NO='IN000000984' and attr_code like '%sn%';
select cfs_name, wcs.CFS_CODE ,wcs.`ACTION`  from wf_customer_service wcs where WORKORDER_NO='IN000000981';



-- 查询service type---对应报文字段type，下拉菜单wo type
select * from OSS_WFM.wfs_service_type wst;
-- 查询network type---对应报文字段catalog，下拉菜单wo catalog
select * from OSS_WFM.wfs_network_type wnt where NETWORK_NAME in ('ADSL','Basic Network');
-- 查询request type---对应报文字段item，下拉菜单request type
select * from OSS_WFM.wfs_request_type wrt;


-- 对于没有SCA的设备，则将unitid送给wfm
select * from wf_post where zone_id=100101;
select* from wf_zone where zone_id in ('1','125','-1');
select distinct ZONE_LEVEL from wf_zone;
select * from wfs_territory_region wtr where FIELD_SERVICE_CODE = 'LK_TC';
select * from wfs_territory_region wtr where wtr.TERRITORY_ID   =16500 and FIELD_SERVICE_CODE = 'LK_TC';
select * from wfs_territory wt where TERRITORY_id =460000;   
select * from wfs_territory_region wtr where wtr.TERRITORY_ID   =138500;
select distinct FIELD_SERVICE_CODE from wfs_territory_region wtr ;


-- 【查询NTT类型的单子承包的team：NTT类型的单子是根据unitId来找对应的领地，而其他的比如tc和ipoi则是根据sca来找的】
-- sca就是zone name
-- 根据item，type, catalog，activityCode的值找到映射的施工服务
select * from wfs_request_type wrt where request_code='QUA';
-- 查询zoneId是多少，unitId就是post_code
SELECT A.POST_CODE, B.ZONE_ID,B.PARENT_ZONE_ID FROM WF_POST A, WF_ZONE B WHERE A.ZONE_ID = B.ZONE_ID AND A.POST_CODE = '24' AND B.ZONE_DOMAIN = 'ASSU' AND B.ZONE_LEVEL = 'U';
-- 然后查询承包的领地，USER_TERRITORY_ID就是zoneId，如果当前zoneId没有领地就去查wf_zone表的parent_zone_id的领地，一直往父节点递归到查到数据为止
select b.TERRITORY_NAME,a.* from wfs_territory_region a, wfs_territory b where a.TERRITORY_ID = b.TERRITORY_ID and a.FIELD_SERVICE_CODE = 'LK_FIELD_QM' and a.USER_TERRITORY_ID =125;



-- 0728修改后的逻辑如下：
-- 查询zoneId是多少，unitId就是post_code
SELECT A.POST_CODE, B.ZONE_ID,B.PARENT_ZONE_ID FROM WF_POST A, WF_ZONE B WHERE A.ZONE_ID = B.ZONE_ID AND A.POST_CODE = '85' AND B.ZONE_DOMAIN = 'ASSU' AND B.ZONE_LEVEL = 'U';
-- 通过ZONE_PATH找到当前ZONE和当前ZONE以上的所有ZONE（就是整条ZONE_PATH）
select* from wf_zone where zone_id=147;
-- 根据item，type, catalog，activityCode的值找到映射的施工服务
select
	b.TERRITORY_NAME,
	a.*
from
	wfs_territory_region a,
	wfs_territory b
where
	a.TERRITORY_ID = b.TERRITORY_ID
	and a.FIELD_SERVICE_CODE = 'LK_FIELD'
	and a.USER_TERRITORY_ID in ('1', '16', '51', '147');
-- 根据terrId找TEAM：（注意时间:当前日期在生效时间内才会查询出来）
select * from wfs_territory_member wtm where wtm.TERRITORY_ID in('111000','11500','12500') and wtm.RESOURCE_TYPE ='T';
select * from wfs_territory where TERRITORY_ID in('88500','17500') ;
select * from wfs_territory_region wtr where TERRITORY_ID in('35000','17500') ;



select b.TERRITORY_NAME,a.* from wfs_territory_region a, wfs_territory b where a.TERRITORY_ID = b.TERRITORY_ID and a.FIELD_SERVICE_CODE = 'LK_TC' and a.USER_TERRITORY_ID =16500;
select * from WF_ZONE where zone_id =580;
select * from WF_POST where post_code='-999';
select * from WF_ZONE where zone_name='PERF'  ;
select * from WF_ZONE where zone_id=235;

select * from wfs_territory_region where USER_TERRITORY_ID  =100101 ;
select * from wfs_territory_region where TERRITORY_ID   =88500 ;

select * from wfs_territory wt where wt.TERRITORY_ID ='135000';

-- 0是施工单，1是预约单，2是服务确认单
select * from wfs_field_detail_template wfdt where  wfdt.FIELD_SERVICE_CODE ='LK_SRI' order by FIELD_SERVICE_CODE ;
select * from wfs_field_spec wfs where wfs.FIELD_SERVICE_CODE ='LK_SRI';



select * FROM wfs_function WHERE FUNCTION_ID IN ('F11220','F11221');
select * FROM wfs_param_lang_change WHERE OBJECT_ID IN ('F11220','F11221');
select * FROM wfs_button WHERE FUNCTION_ID IN ('F11220','F11221');

select * from wfs_param wp where wp.PARAM_CODE like '%bulk%';


-- bulk job开始执行时间
INSERT INTO oss_wfm.wfs_param
(AREA_ID, PARAM_CODE, PARAM_VALUE, IS_GLOBAL, NOTES, CREATE_USER, STATE, MODIFY_USER, CREATE_DATE, MODIFY_DATE)
VALUES('-1', 'LINKNET_BULK_JOB_START_TIME', '00:00', 'Y', NULL, NULL, 'A', NULL, '2025-04-25 22:45:43', '2025-04-25 22:45:43');

-- 问卷表
select * from  wf_lk_questionare where TASK_ORDER_NO ='250806164629304345';
select * from  wf_lk_questionare where REQUEST_NO ='L20250720998IN';

-- moa回单选择的problem实例表
select * from wf_lk_problem_fix where REQUEST_NO ='IPOI20250806976524';
-- 映射表
select * from  wfs_lk_params where PARAM_CATALOG = 'RC';


select * FROM wfs_dmo_impl_prj WHERE DMO_CODE = 'TERRITORY_TEAM';

select BIZ_INST_ID, CONTENT from wf_task_biz_inst where TASK_ORDER_NO = '250729205204523262' AND BIZ_CODE = 'EQUPROCESS'

select * from wf_task_biz_inst_attr where BIZ_INST_ID = '250729205204523271';

-- fail code对应解释
select * from WFS_TRANSLATION where TRANLATE_CODE like 'FAIL%';



-- 不同的业务类型配置的按钮
select * FROM `wfs_button_filter` WHERE (`BUTTON_CODE` = 'B11021') and (`TASK_STATUS` = 'S002') and (`FIELD_SERVICE_CODE` = 'LK_TCD') and (`FE_STATUS` = 'FE001');
select * FROM `wfs_button_filter` WHERE (`BUTTON_CODE` = 'B11021') and (`TASK_STATUS` = 'S001') and (`FIELD_SERVICE_CODE` = 'LK_TCD') and (`FE_STATUS` = 'FE001');

select * from wf_task wt where `FIELD_SERVICE_CODE` = 'LK_TCD' and `TASK_STATUS` = 'S001' and `FE_STATUS` = 'FE001' and wt.FAIL_CODE is not null;



select * from wfs_skill ws where ws.SKILL_ID =3;
select * from wfs_team_skill where team_id=1400;
select * from wfs_team where TEAM_ID =

select * from wfs_team wt where wt.TEAM_NAME  = 'CC Team2'; 
select * from wfs_territory_member wtm where RELA_RESOURCE_ID  =1362;
select * from wfs_territory_member wtm where TERRITORY_ID  =435000 and RESOURCE_TYPE = 'T' and TERRITORY_FLAG = 'S';

select * from wfs_territory wt where wt.TERRITORY_ID =435000;


SELECT * FROM WFS_PARAM WHERE PARAM_CODE = 'LK_CLOCK_IN_PUSH';
SELECT * FROM WFS_PARAM WHERE PARAM_CODE = 'START_DISPATCH_MONITOR_TIME';

INSERT INTO oss_wfm.wfs_param
(AREA_ID, PARAM_CODE, PARAM_VALUE, IS_GLOBAL, NOTES, CREATE_USER, STATE, MODIFY_USER, CREATE_DATE, MODIFY_DATE)
VALUES('-1', 'START_DISPATCH_MONITOR_TIME', '00:00-23:00', 'Y', '', 1, 'A', 1, '2025-04-09 11:39:13', '2025-04-09 11:39:13');



select EXT_APPOINT_NO ,ACTION_TYPE    from wf_task where  WORKORDER_NO  ='IN000000440' ;
select APPOINTMENT_COUNT  from wf_ext_appointment where APPOINT_NO in ('D_250816125605748529','D_250816130105748674');



-- inbound和outbound
select * from wf_lk_inout_bound where request_no='L20250821IN01';


select * from wf_workorder_customer wwc where wwc.WORKORDER_NO ='W250821155030267412';



select * from  wfs_param_lang_change where CHANGE_ID ='100128';


SELECT * FROM 

