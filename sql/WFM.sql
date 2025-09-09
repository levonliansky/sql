/*自服务相关sql*/
select * from oss_opb.opb_msg_inst_content_detail  where CONTENT like "%Verification%" order by CREATE_DATE desc ;

SELECT * FROM oss_opb.opb_msg_inst_content_detail 
WHERE CONTENT LIKE '%Verification%' 
AND CREATE_DATE >= DATE_SUB(NOW(), INTERVAL 3 MONTH)
ORDER BY CREATE_DATE DESC;

delete from oss_opb.opb_msg_inst_content_detail  where create_date <= '2025-01-01 10:10:10'

select  wc.CONTACT_TEL,wc.CUST_ID from oss_wfm.wf_workorder_customer wc 

select * from wfs_param WHERE  PARAM_CODE like '%SELFDESK%'


-- If you only need recent records, limit the date range
SELECT * FROM oss_opb.opb_msg_inst_content_detail 
WHERE CONTENT LIKE '%Verification%' 
AND CREATE_DATE >= '2025-01-01'  -- Adjust this date as needed
ORDER BY CREATE_DATE DESC
LIMIT 1000;  -- Add reasonable limit


-- 修改账号密码为11

SELECT * FROM oss_opb.bfm_user WHERE USER_CODE IN ('Ada1729177276')

UPDATE oss_opb.bfm_user SET pwd = '{bcrypt}$2a$10$j8/WT6F8b1NNOZ1Kc/M6U.TCOoAVkHwOWbjCJ2p4/4HceQOCmFFVW'  WHERE USER_ID IN (1674)    






select a.APPOINT_NO ,a.* from wf_appointment a where EXT_APPOINT_NO  ='250721161703437142' 

select * from wf_ext_appointment where APPOINT_no ='250721161703437142'

select wt.APPOINT_NO ,wt.EXCEPTION_DATE , wt.* from wf_task wt where TASK_ORDER_NO ='250530143500330676' 2025-05-30 13:00:00 2025-05-30 16:00:00

select * from wf_workorder where WORKORDER_NO ='TESTlevon202500530recreate01'

select wt.ACTION_TYPE ,wt.* from wf_task  wt where WORKORDER_NO ='TESTlevon202500530recreate01'

select * from wf_task where TASK_ORDER_NO ='250427150800244147'



select * from ma_message mm  where TASK_ORDER_NO ='250530143500330676'
-- 派单相关脚本
SELECT * FROM WFS_PARAM WHERE PARAM_CODE LIKE '%appointConf%'
UPDATE WFS_PARAM SET PARAM_VALUE = '{"appointStartDayPlus":"0"}' WHERE PARAM_CODE = 'appointConf'
appointStartDayPlus:
0: 表示可以预约今天
1: 表示最早只能预约明天,也是控制前台的预约开始时间
预约明天的任务的截止时间,默认是17点

新增过了这个时间接口预约查询不再返回明天的时间片
接口预占明天的时间片会报错,前台不影响

新增前台和接口都不能返回今天的时间片,不能预占今天的时间片,这个不是参数控制
select * from wfs_param where PARAM_CODE = 'NOT_TC_TASK_TOMORROW_APPOINT_DEADLINE'

select * from oss_wfm.WFS_FIELD_SPEC_ATTR





UPDATE wfs_param SET PARAM_VALUE = '17:00' WHERE PARAM_CODE = 'NOT_TC_TASK_TOMORROW_APPOINT_DEADLINE'

select * from wf_zone wz where ZONE_NAME ='sub IP Core'

select * from wf_post wp where ZONE_ID ='51'

select * from wf_task where TASK_ORDER_NO ='250604171717075795'

select * from wfs_territory wt where TERRITORY_ID ='12500'

select* from task_attr



select * from WF_LK_FIELD_OPER_TRACK where FIELD_WORKORDER_NO  ='250605161417132938'

select * from wfs_lk_params  where PARAM_CATALOG = 'CHC_TASK_CATG'

select * from wf_workorder_attr wwa where WORKORDER_NO ='TESTLevon20250606INtaskcode01' 



select * from wf_post  where   POST_CODE ='60'

select * from wf_zone wz where ZONE_NAME='KAB. KARANGANYAR' 

select * from wfs_territory_region wtr 

select * from wfs_territory wt where TERRITORY_NAME ='Assuarnce01'

select * from wf_task_biz_inst where TASK_ORDER_NO='250609164101029333';

select * from wf_lk_xl_status wlxs where REQUEST_NO ='TESTLevon20250523srZH03'

select * from wf_task_process_attr where request_no ='TESTLevon20250610SR03'

select wt.FAIL_CODE ,wt.TASK_STATUS , wt.* from  wf_task wt where  TASK_STATUS ='S002' and ACTION_TYPE ='0' and TASK_CODE ='FIH'

select wt.FAIL_CODE ,wt.TASK_STATUS ,wt.* from wf_task wt  where TASK_ORDER_NO like '%411338%'

select * from wfs_status ws 

select * from wfs_field_detail_template wfdt  

select * from wfs_param wp where  

select * from wfs_field_detail_template wfdt 

INSERT INTO oss_wfm.wf_lk_xl_status
(ID, REQUEST_NO, WORKORDER_NO, STATUS, REMARK, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE, SHARDING_KEY, SHARDING_CODE, PARTITION_ID)
VALUES('2025061103', 'TESTLevon20250523srZH03', 'WOTESTLevon20250523srZH03', 'DOCUMENT_NEED_REVISED', '', 'A', '2025-06-11 10:42:08', 1, 1, '2025-06-11 10:42:08', 'TESTLevon20250523srZH03', NULL, NULL);

INSERT INTO wf_lk_xl_status

(ID, REQUEST_NO, WORKORDER_NO, STATUS, REMARK, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE, SHARDING_KEY, SHARDING_CODE, PARTITION_ID)

VALUES('121212233', 'TESTLevon20250523SRregister05', 'WOTESTLevon20250523SRregister05', 'DOCUMENT_NEED_REVISED', '', 'A', '2025-04-17 10:42:08', 1, 1, '2025-04-17 10:42:08', 'TESTDX20241218014', NULL, NULL);

select * from wfs_param wp where PARAM_CODE  like '%isA%'

select * from wf_trace wt where 

select * from ln_ofs_base_data_detail

select * from wf_zone wz where PARENT_ZONE_ID ='92'  ='Bali'92 103

select * from wf_post wp where ZONE_ID ='103'

select * from wfs_crew_member wcm where CREW_ID ='2244'

select * from wfs_crew_infor wci  where CREW_NAME like '%lianskyTerritory%' 2443

INSERT INTO oss_wfm.wfs_crew_member
(MEMBER_ID, CREW_ID, USER_ID, LEADER, USER_TYPE, EFF_DATE, EXP_DATE, VALID_DATE, SP_ID, STATE, CREATE_USER, CREATE_DATE, MODIFY_USER, MODIFY_DATE)
values
('2508181502006899990', 2443, 1669, 'Y', NULL, NULL, NULL, '2025-08-18', 0, 'A', 1, '2025-06-12 15:02:31', 1, '2025-06-12 15:02:31'),
('2508181502006899991', 2443, 1670, 'N', NULL, NULL, NULL, '2025-08-18', 0, 'A', 1, '2025-06-12 15:02:31', 1, '2025-06-12 15:02:31');

/*账号相关脚本*/

select * from bfm_user bu where USER_NAME ='Ada1728745274_edit'2089

select * from wf_task wt where TASK_ORDER_NO ='250612175818154017'

select * from wfs_territory wt where TERRITORY_ID ='435000' 20250417test1

select * from wfs_team wt where TEAM_ID ='1404'

select * from wfs_lk_params a where a.PARAM_CATALOG = 'RC';

select * from wf_customer_service_attr a where a.ATTR_CODE = 'BQUIP' and WORKORDER_NO ='C1749611012'

select * from wf_customer_service_attr a where a.ATTR_CODE = 'DEVICETYPE' and WORKORDER_NO ='WO20250611001' 

select a.WO_CATALOG from wf_workorder a;

select * from wf_task wt  where TASK_ORDER_NO ='250612154417781934' or TASK_ORDER_NO ='250613112919495846'

select * from wfs_lk_chat_param 


-- 通过user 反查territory

WITH user_teams AS (
    SELECT wtu.TEAM_ID
    FROM wfs_team_user wtu
    JOIN bfm_user bu ON wtu.USER_ID = bu.USER_ID
    WHERE bu.USER_code = 'NIN'
)
SELECT
    wt.TERRITORY_NAME,
    wt2.TEAM_NAME
FROM
    wfs_territory wt
JOIN
    wfs_team wt2 ON wt2.TEAM_ID IN (SELECT TEAM_ID FROM user_teams)
WHERE
    wt.TERRITORY_ID IN (
        SELECT TERRITORY_ID
        FROM wfs_territory_member
        WHERE RELA_RESOURCE_ID IN (SELECT TEAM_ID FROM user_teams)
    );

select * from wfs_team wt where TEAM_ID  in (130)
select * from wfs_team_user wtu where USER_ID  in (select user_id from bfm_user where user_code = 'fabadi')







-- 新增定制菜单 Skill Management
DELETE FROM bfm_priv WHERE PRIV_ID = 21011;
INSERT INTO bfm_priv (PRIV_ID, PRIV_TYPE, PRIV_CODE, PRIV_NAME, COMMENTS, URL, STATE, STATE_DATE, PRIV_EL)
VALUES (21011, 'M', 'WFM_SKILL_MANAGEMENT_2', 'Skill Management', null, 'oss_bp/wfm/config/skill/views/Skill', 'A',
        SYSDATE(), '/wfm/qrySystemInfo|/wfm/querySkillCatalog|/wfm/qrySkillCount|/wfm/addSkill|/wfm/modSkill|/wfm/delSkill|/wfm/addSkillCatalog|/wfm/modSkillCatalog|/wfm/delSkillCatalog|/wfm/menuAuthority/qryUserAuthority|/opb/SequenceGenerator');

DELETE FROM bfm_menu WHERE MENU_ID = 21011;
INSERT INTO bfm_menu (MENU_ID, ICON_URL, STATE, STATE_DATE, MENU_TYPE)
VALUES (21011, null, 'A', SYSDATE(), 'S');

delete from bfm_portal_menu where PORTAL_ID = 20000 and PARTY_ID = 21011;
INSERT INTO bfm_portal_menu (PORTAL_ID, TYPE, PARTY_ID, PARENT_ID, SEQ, STATE, STATE_DATE)
VALUES (20000, '1', 21011, null, 1044, 'A', sysdate());

-- 把产品的 skill management 菜单置为X
UPDATE bfm_priv SET STATE = 'X' WHERE PRIV_ID = 20020;


select * from wf_zone wz where ZONE_ID ='73'

select * from wf_post wp where POST_CODE ='B06'

select * from oss_moa.ma_message where task_order_no = '250611155217502644'


select * from bfm_user bu where bu.USER_NAME ='Adele1703257668'

SELECT * FROM wfs_lk_apartment_timeslot; 


select * from wf_workorder_attr where ATTR_CODE = 'woTmfID' and WORKORDER_NO = 'C1748608394' 1372  C1748608394

select * from wfs_lk_questionare_form where  BUSI_CATALOG

select * from wf_lk_questionare where WORKORDER_NO ='W250517225900124580'

select * from ma_message mm where CONTENT like '%Work Order telah dibatalkan%' order  by CREATE_DATE  desc

select * from ln_ofs_base_data_detail    NetworkCleanup  

select  * from wf_post wp where POST_CODE ='85'

select * from wf_zone wz  where ZONE_ID ='147'

select * from wfs_territory wt  where TERRITORY_ID ='12500'

select * from WFS_LK_TELEGRAM_INFO;

SELECT * FROM wfs_lk_apartment_timeslot

select * from wfs_param t where t.PARAM_CODE = 'LK_CREW_SHIFT_IMPORT_LIMIT';

-- 派单检查的脚本

select * from OSS_wfm.wf_task_crew_member wtcm where id

select *  from OSS_wfm.wfs_crew_member wcm  where CREW_ID ='1983'

select * from OSS_wfm.wfs_crew_infor wci where  CREW_CODE like 'lianskyTerritory_Crew01%'
 
select * from OSS_wfm.bfm_user bu where USER_code ='Ada1716562913' 1645 1646

select * from wfs_team_user wtu where USER_ID ='1438'

select * from wfs_team wt where team_id ='1360'

-- dev 数据
-- member ： 1438  1446
-- crew ： crew01 regular  2265 event ：2415

-- test 数据

-- member ：1645 1646
-- crew ： regular 1983 event 1982




INSERT INTO oss_wfm.wfs_crew_member
(MEMBER_ID, CREW_ID, USER_ID, LEADER, USER_TYPE, EFF_DATE, EXP_DATE, VALID_DATE, SP_ID, STATE, CREATE_USER, CREATE_DATE, MODIFY_USER, MODIFY_DATE)
VALUES
    (202508121749001, 2265, 1438, 'Y', NULL, NULL, NULL, '2025-09-03', 0, 'A', 1, '2025-08-10 20:21:33', 1, '2025-07-18 20:21:33'),
    (202508121749002, 2265, 1446, 'N', NULL, NULL, NULL, '2025-09-03', 0, 'A', 1, '2025-08-10 20:21:33', 1, '2025-07-18 20:21:33');








select  wt.FAIL_CODE ,wt.HANDLE_USER_ID  , wt.* from wf_task wt where wt.TASK_ORDER_NO ='250811111329493064'




select distinct user_id  from opb_notification 

select * from opb_notification on2 



select * from wfs_team_user wtu 



select * from wf_field_request wfr where request_type = 'MAT_USE'

select * from wf_task wt where REQUEST_NO ='CTT20250617388522'

select * from wfs_lk_questionare_form

select * from wf_workorder_attr wwa where ATTR_CODE ='salesCode'

select * from WFS_LK_TELEGRAM_INFO;

Bandung

INSERT INTO oss_wfm.wfs_lk_telegram_info
(ZONE_ID, NOTIFY_TYPE, BRANCH_CODE, EMAIL, CHAT_ID, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE)
VALUES('70', 'INSPECTOR', 'West', '', '-1001293619651', 'A', '2025-05-21 20:30:55', 1, 1, '2025-05-21 20:30:55');


select * from bfm_user  where user_id = '34905' USER_CODE  ='adarmawan2' 34905

select * from wfs_team_user where user_id ='34905'

select * from wfs_team_user wtu where TEAM_ID ='200'

select * from wfs_team wt where team_id ='155' or team_id='200'


select wui.USER_TYPE, wui.* from wfs_user_infor wui where user_id ='34905' and user_type = 'P'




SELECT COUNT(*)
FROM (SELECT A.TEAM_ID,
             A.TEAM_NAME,
             C.USER_ID,
             IFNULL(D.USER_CODE, C.USER_CODE) USER_CODE,
             IFNULL(D.USER_NAME, C.USER_NAME) USER_NAME,
             IFNULL(D.PHONE, C.PHONE_NO)      PHONE_NO,
             IFNULL(D.EMAIL, C.E_MAIL)        E_MAIL,
             B.LEADER,
             B.IS_VIRTUAL
      FROM (SELECT TEAM_ID, TEAM_NAME
            FROM WFS_TEAM
            WHERE STATE = 'A'
              AND FIND_IN_SET(200, TEAM_PATH)
              AND TEAM_ID = 200) A,
           WFS_TEAM_USER B,
           WFS_USER_INFOR C
             LEFT JOIN BFM_USER D ON C.USER_ID = D.USER_ID AND D.STATE = 'A'
      WHERE A.TEAM_ID = B.TEAM_ID
        AND B.USER_ID = C.USER_ID
        AND B.STATE = 'A'
        AND C.USER_TYPE IN ('P', 'M')) T
WHERE 1 = 1


select * from wfs_territory_manager wtm 

select * from wfs_territory wt 

select * from wfs_message_template

select * from wfs_status ws  



INSERT INTO wfs_param
(PARAM_CODE, PARAM_VALUE)
VALUES('SELFDESK_PARAM', '{"checkHisRange":"6","loginType":"TEL","appointToday":"N","contactUs":{"contactAddress":"Rooms 801, 901, 1001, 1101, Building 10, Xincheng Science and Technology Park, No. 588, Yuexixi Avenue, Lugu Sub-district, Changsha High-tech Development Zone","contactPos":"112.87,28.22","contactMethod":[{"type":"PHONE","value":"0731-89961914"},{"type":"EMAIL","value":"iwhalecloud@iwhalecloud.com"}],"socalMedia":[{"type":"FB","value":"XXXX"}]},"banner":[{"imgUrl":"moa/logo/img/banner1.png","linkUrl":"https://cn.bing.com/"}]}');


select * from wfs_param where PARAM_CODE='SELFDESK_PARAM'

select * from wf_lk_attchment_xl where REQUEST_NO  ='WSY2025062505'

select * from wfs_crew_member wtcm where CREW_ID  ='2184'

select * from wfs_crew_infor wci  where CREW_NAME ='crewlst001'

select * from bfm_user bu where USER_ID ='2246'

/*跳过环节脚本*/
select * from wf_task_biz_inst where TASK_ORDER_NO ='250718222502877729';

update wfs_task_spec_type set SKIP ='N' where SPEC_TYPE_CODE ='WORKLETTER';

select * from wfs_task_spec_type where SPEC_TYPE_CODE ='WORKLETTER'




select * from wf_task wt where REQUEST_NO ='REQ20250701938009'

select  wlax.status,wlax.FAIL_DESC ,wlax.* from wf_lk_attchment_xl wlax   order by wlax.CREATE_DATE desc; 

ALTER TABLE wf_lk_attchment_xl MODIFY COLUMN FAIL_DESC VARCHAR(4000);

select * from wfs_button_filter where BUTTON_CODE  = 'B11007' and TASK_STATUS  = 'S001';


select * from  wfs_workui_template_group


FYG01100

select * from im_device a, im_dev_2_dev b where a.device_id=b.device_id and a.RES_SPEC_ID ='CM_FN' and a.UNIT_ID ='-1' ;
-- 修改SCA为W08
select * from im_fibernode where device_id='250506100115385';
-- 修改unit id为85（dev）
select * from im_device where FULL_NAME ='ASL21100'

delete from of_request_resource orr where request_no='QUA20250527689503';

select a.ZONE_PATH,a.* from wf_zone a where ZONE_NAME = 'SCA5';

select *from oss_wfm.wf_task_biz_inst where TASK_ORDER_NO='250702111323189086' ;


select * from wf_zone wz  where ZONE_ID ='147'

select * from wf_post wp  where POST_CODE ='85'

select * from wfs_lk_apartment_timeslot wlat 


/*questionnaire 表*/
select * from wf_lk_questionare where QUESTION_ID ='250426191300225090'  REQUEST_NO ='CQ20250704162755'

select ta.ATTR_VALUE20 ,ta.ATTR_VALUE21 ,ta.ATTR_VALUE22, ta.* from wf_task ta where REQUEST_NO ='CQ20250704162755'



/*审核相关脚本*/
SELECT TASK_ORDER_NO FROM WF_TASK_ATTR WHERE ATTR_CODE = 'WF_MAT_AUDIT' AND ATTR_VALUE = 'D'

select * from wf_field_request wfr where TASK_ORDER_NO ='250703102924381476'

select * from WF_TASK_ATTR where ATTR_CODE = 'WF_MAT_AUDIT' and TASK_ORDER_NO ='250703102924381476'


/*QC相关脚本-查QCjob下的QC单*/
select * from wf_lk_qcjob_dtl wlqd where JOB_ID ='QC2507041850778054'

select * from wf_lk_qcjob wlq order by CREATE_DATE desc

# 查qc对应install单号
select * from wf_lk_qcjob_dtl t where t.QC_TASK_NO = '250704184100734013';

# // 查装机问卷内容
select * from wf_lk_questionare t where t.QUESTION_CATALOG =  'QUESTIONAIRE' and t.TASK_ORDER_NO = '250703144224398458';



/*revise document相关脚本，先插入数据后按钮才能展示*/
select * from wf_lk_xl_status wlxs 

INSERT INTO wf_lk_xl_status

(ID, REQUEST_NO, WORKORDER_NO, STATUS, REMARK, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE, SHARDING_KEY, SHARDING_CODE, PARTITION_ID)

VALUES('12121223344', '	L20250703INnodropHFC', 'IN000000493', 'DOCUMENT_NEED_REVISED', '', 'A', '2025-07-03 15:42:08', 1, 1, '2025-07-03 15:42:08', 'TESTDX20241218014', NULL, NULL);


/*task order 查询*/
select * from wf_task wt  where TASK_ORDER_NO in ('250703171224482535','250703171224482548','250703171224482774','250703171224482776','250703171224482787')


select * from wf_workorder_attr where attr_code = 'ftax' and WORKORDER_NO ='IN000000200'

select distinct wt.COMPLETE_TYPE  from oss_wfm.wf_task wt where TASK_STATUS ='S007' and FE_STATUS ='FE007'

select * from oss_wfm.WF_TASK_PROCESS_ATTR wt where TASK_ORDER_NO ='250711155901516594'

select wt.DISPATCH_TIME ,wt.* from oss_wfm.wf_task wt where WORKORDER_NO ='IN000000220'
select * from oss_wfm.wfs_status ws 

select wt.ATTR_VALUE20  ,wt.* from oss_wfm.wf_task wt where TASK_ORDER_NO ='250716141026141710'



select *  from wf_task wt order by wt.PLAN_ARRIVAL_TIME desc


alter table wf_chat_session add column LATE_NOTIFY_FLAG CHAR(1);
alter table wf_chat_session_his add column LATE_NOTIFY_FLAG CHAR(1);

alter table wf_lk_inout_bound add column CONFIRM_STATUS varchar(64);
alter table wf_lk_inout_bound_his add column CONFIRM_STATUS varchar(64);

select * from oss_wfm.wf_chat_session where WORKORDER_NO ='IN000000202'   LATE_NOTIFY_FLAG ='Y'

select * from wf_lk_inout_bound 

select * from OPB_NOTIFICATION_TYPE where 


INSERT INTO oss_opb.opb_notification_type
(type_id, type_code, type_name, detail_page_url, total_service_url)
VALUES(1002, '73test', '73test', NULL, NULL);


select * from wf_lk_skill_mapping wlsm 

select * from wf_lk_report_dash_sla wlrds 

SELECT * FROM wf_task wt 
WHERE wt.DISPATCH_TIME BETWEEN '2025-07-10 17:00:00' AND '2025-07-10 17:59:59' and ACTION_TYPE ='0' and TASK_CODE in ('AHR','FIH') 

select * from wf_task wt  where wt.complete_TIME BETWEEN '2025-07-10 17:00:00' AND '2025-07-10 17:59:59' and ACTION_TYPE ='0' and TASK_CODE in ('AHR','FIH') and wt.DISPATCH_TIME BETWEEN '2025-07-10 17:00:00' AND '2025-07-10 17:59:59'

SELECT * FROM wf_task wt 
WHERE wt.CREATE_DATE  BETWEEN '2025-07-10 17:00:00' AND '2025-07-10 17:59:59' and ACTION_TYPE ='2' and TASK_CODE in ('AHR','FIH') 

SELECT * FROM wf_task wt 
WHERE wt.CREATE_DATE  BETWEEN '2025-07-10 17:00:00' AND '2025-07-10 17:59:59' and ACTION_TYPE ='2' and TASK_CODE in ('AHR','FIH') and wt.complete_TIME BETWEEN '2025-07-10 17:00:00' AND '2025-07-10 17:59:59'

SELECT
    wcr.*
FROM
    wf_confirm_result wcr
LEFT JOIN
    wf_task wt ON wt.TASK_ORDER_NO = wcr.TASK_ORDER_NO
WHERE
    wcr.CREATE_DATE BETWEEN '2025-07-10 17:00:00' AND '2025-07-10 17:59:59'
    AND wcr.CONFIRM_RESULT = '0'
    AND wt.ACTION_TYPE = '2'
    AND wt.TASK_CODE IN ('AHR', 'FIH')




SELECT TASK_ORDER_NO, DATE_FORMAT(COMPLETE_TIME, '%Y-%m-%d %H:%i:%s') COMPLETE_TIME FROM WF_TASK WHERE DISPATCH_TIME BETWEEN STR_TO_DATE(?, '%Y-%m-%d %H:%i:%s')
                AND STR_TO_DATE(?, '%Y-%m-%d %H:%i:%s') AND ACTION_TYPE = '0' AND TASK_CODE IN ('AHR', 'FIH');


-- 手机popup通知消息

select *from oss_moa.ma_login where FCM_TOKEN is not null ;
SELECT * FROM oss_moa.ma_message order by CREATE_DATE desc ;

select * from bfm_user bu where USER_ID ='2092'






DELETE from opbs_trigger_exec where TRIGGER_ID = 'WF_DASH_SLA_REPORT';
INSERT INTO opbs_trigger_exec (TRIGGER_ID, TRIGGER_NAME, DESCRIPTION, TRIGGER_CLAUSE, TRIGGER_INFO, CALL_TYPE,
                               REPEAT_FLAG, SYSTEM_ID, SYSTEM_NAME, STATE, CREATE_DATE, CREATE_USER, TOPIC,
                               EFF_DATE, EXP_DATE, REDO_FAIL)
VALUES ('WF_DASH_SLA_REPORT', 'Dash Sla Report', 'Dash Sla Report',
        'com.ztesoft.zsmart.oss.wfm.linknet.job.LinknetDealDashSlaJob', '0 1 0/1 * * ? ', '1', '1', 'OSS_WFM', 'OSS_WFM',
        'A', sysdate(), 1, 'OSS_WFM_DASH_SLA_JOB', '2024-04-01 16:00:00', '2099-08-08 16:00:00', 'X');


DELETE FROM OPBS_MQ_TOPIC_TABLE where APP_NAME = 'oss-wfm' and CONSUMER_NAME = 'wfmDashSlaReportConsumer';
INSERT INTO OPBS_MQ_TOPIC_TABLE (APP_NAME, CONSUMER_NAME, TOPIC, SUBSCRIBE_TOPIC, TAG, MSG_CLASS, MIN_THREAD, MAX_THREAD,
                                 MSG_MODE, BATCH_MAX_SIZE, RETRY_CNT, IGNORED_DO_WORK, STATE, CREATE_DATE, CREATE_USER,
                                 MODIFY_DATE, MODIFY_USER, notes, INTERCEPTOR, EXCLUDE_INTERCEPTOR)
VALUES ('oss-wfm', 'wfmDashSlaReportConsumer', 'OSS_WFM_DASH_SLA_JOB', null, null, 'com.ztesoft.zsmart.oss.opb.base.timingjob.TaskJobConsumer',
        1, 1, '1', 0, 0, '0', 'A',
        sysdate(), 1, sysdate(), -1, null, 'com.ztesoft.zsmart.oss.opb.base.timingjob.interceptor.TiggerJobMsgExecutionInterceptor', '1');


select * from wf_chat_session where TASK_ORDER_NO ='250711173001524789'


select * from wf_workorder_contact wwc where WORKORDER_NO ='IN000000652'

-- 铃铛通知

select * from oss_opb.opb_notification where user_id = '1047'

select * from bfm_user bu where USER_ID ='1047'

select * from oss_opb.opb_notification_type



select * from wf_task_attr wta  where TASK_ORDER_NO ='250717113026174678'

select * from wf_workorder_attr wwa where WORKORDER_NO ='IN000000704'



select *from oss_moa.ma_login where FCM_TOKEN is not null ;

-- 经纬度信息获取 im表
select * from im_housemaster ih where SITE_ID ='00100004' DPI14500

select * from im_site where SITE_ID ='250609190101814'

select * from im_device id where FULL_NAME ='DPI14500' 

SELECT B.LONGITUDE,B.LATITUDE ,B.RT ,B.RW,A.*  FROM  IM_HOUSEMASTER A 
  LEFT JOIN IM_HP_ADDRESS B ON  A.ADDRESS_ID =B.ADDRESS_ID 
    WHERE A.SITE_ID ='00100004' 
    
110.323839  -7.80051   
    
select *  from im_housemaster ih where site_id ='00100004'   DPI14500
    
 select * from im_hp_address B where  ADDRESS_ID ='100000306'
 
 
 -- whatsapp 消息表
 
 select * from wf_lk_msg_inst where BUSI_NO ='L2025072114IN'
 
 select * from wf_lk_report_wo_servco wlrws


 
DELETE FROM wfs_lk_msg_function_mapping WHERE ID IN ('17', '18', '19');

INSERT INTO wfs_lk_msg_function_mapping 
(ID, FUNCTION_ID, SEND_FUNCTION_ID, FIELD_SERVICE_CODE, ARRIVAL_TIME, TASK_STATUS, 
FE_STATUS, COMPLETE_TYPE, INCOMPLETE_REASON, PROCESS_COUNT, `TYPE`, 
TASK_CATEGORY, STATE) 
VALUES
(17, 'F11002', 'F11002', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'OT6,OT7,OT8', NULL, 'A'),
(18, 'F11002', 'F11461', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'OT9', NULL, 'A'),
(19, 'F11002', 'F11462', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'OT10', NULL, 'A');



SELECT * FROM WFS_PARAM WHERE PARAM_CODE LIKE '%appointConf%'

select * from wf_task wt 




INSERT INTO wf_lk_xl_status

(ID, REQUEST_NO, WORKORDER_NO, STATUS, REMARK, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE, SHARDING_KEY, SHARDING_CODE, PARTITION_ID)

VALUES('121212233112', 'No202507241001', 'WOA202507241001', 'DOCUMENT_NEED_REVISED', '', 'A', '2025-04-17 10:42:08', 1, 1, '2025-04-17 10:42:08', 'TESTDX20241218014', NULL, NULL);


-- 检查缓存删除的功能对应的脚本；

select TASK_ORDER_NO,WORKORDER_NO,FIELD_WORKORDER_NO from wf_task wt where REQUEST_NO ='L2025073016IN03' ;

select * from wf_request_order wro where REQUEST_NO ='L2025073016IN03' ;

select * from wf_field_workorder_oper where FIELD_WORKORDER_NO in ('IN000000846') ;

select * from wf_field_workorder where FIELD_WORKORDER_NO in ('IN000000846') ;

select REQUEST_NO,CUST_ORDER_NO from wf_workorder ww where WORKORDER_NO in ('IN000000846') ;

select * from wf_workorder_rela wwr where WORKORDER_NO ='IN000000846';

select * from wf_task_attr wta where TASK_ORDER_NO in (250730170226856894) ;

select * from wf_appointment wa where 



-- 缓存插入模拟数据

select * from wf_cache_reload

INSERT INTO oss_wfm.wf_cache_reload
(CACHE_ID, CACHE_TYPE, REQUEST_NO, EXTEND_KEY, STATUS, USER_ID, GROUP_NO, RELEVANCY, CREATE_USER, STATE, MODIFY_USER, CREATE_DATE, MODIFY_DATE)
VALUES(202508301, 'TASK', 'L20250829IN01', NULL, 'S', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

select wt.SCHEDULE_DATE, wt.* from wf_task wt where REQUEST_NO ='L20250829IN01'




-- 参数表
-- 代表今天的调度参数

select * from wfs_param where PARAM_CODE like '%minutesSpentLimit%'

select * from wfs_param wp  where wp.PARAM_CODE like '%Future%'

select * from wfs_param wp where wp.PARAM_CODE like '%unimprovedMillisecondsSpentLimit%' or wp.PARAM_CODE like '%Future%' or PARAM_CODE like '%minutesSpentLimit%'

delete from wfs_param where PARAM_CODE= 'minutesSpentLimitFuture';

INSERT INTO oss_wfm.wfs_param
(AREA_ID, PARAM_CODE, PARAM_VALUE, IS_GLOBAL, NOTES, CREATE_USER, STATE, MODIFY_USER, CREATE_DATE, MODIFY_DATE)
VALUES('default', 'minutesSpentLimitFuture', '', 'Y', '????????????', NULL, NULL, NULL, NULL, NULL);

delete from wfs_param where PARAM_CODE= 'unimprovedMillisecondsSpentLimitFuture';

INSERT INTO oss_wfm.wfs_param
(AREA_ID, PARAM_CODE, PARAM_VALUE, IS_GLOBAL, NOTES, CREATE_USER, STATE, MODIFY_USER, CREATE_DATE, MODIFY_DATE)
VALUES('default', 'unimprovedMillisecondsSpentLimitFuture', '', 'Y', '???????????????????????', NULL, NULL, NULL, NULL, NULL);


select * from wf_lk_pre_appoint wlpa where wlpa.TASK_ORDER_NO ='250731165326887340'

select ww.DEADLINE_TIME ,ww.* from wf_workorder ww where ww.WORKORDER_NO ='SR000000346'

select * from wfs_param where PARAM_CODE like '%LINKNET_DEAD_LINE_CONFIG%'

select * from WFS_DICT where SM_TABLE_ENAME = 'SAME_DAY_TYPE' and SM_FIELD_ENAME = 'SAME_DAY_TYPE';

select wt.EXCEPTION_DATE ,wt.* from wf_task wt where wt.TASK_ORDER_NO ='250801173405138196'

select wt.ATTR_VALUE1 ,wt.* from wf_task wt where wt.TASK_ORDER_NO  ='250731140026880577'

select * from wf_workorder_attr wwa where wwa.ATTR_CODE like '%SAME_DAY_TYPE%' and workorder_no =''


DELETE FROM wfs_param where PARAM_CODE = 'endTomorrowScheduleTime';

INSERT INTO wfs_param (AREA_ID, PARAM_CODE, PARAM_VALUE, IS_GLOBAL, NOTES, CREATE_USER, STATE, MODIFY_USER, CREATE_DATE, MODIFY_DATE) 
VALUES ('default', 'endTomorrowScheduleTime', '20:00', 'Y', null, null, null, null, null, null);

select * from wfs_param where PARAM_CODE = 'endTomorrowScheduleTime';

select distinct wt.COMPLETE_TYPE  from wf_task wt where wt.TASK_ORDER_NO ='250722203926363281'


select
	wt.ACCEPT_DATE ,
	wt.SETOUT_TIME ,
	wt.ARRIVAL_TIME ,
	wt.LEAVE_TIME ,
	wt.COMPLETE_TIME ,
	wt.COMPLETE_TYPE ,
	wt.*
from
	wf_task wt
where
	wt.TASK_ORDER_NO = '250805143105278403'
	
	
	
select * from wf_task_process_attr wtpa where wtpa.TASK_ORDER_NO ='250805143105278403'
	
	
	
select * from wfs_status ws where ws.STATUS_CODE like '%S00%'	

select * from WFS_WORKUI_PROPERTY

SELECT t.PARAM_NAME FROM wfs_lk_params t where t.PARAM_TYPE = 'CHC_TASK' and t.PARAM_CATALOG = 'CHC_TASK_CATG'

select * from wfs_lk_params wlp where wlp.PARAM_CATALOG =

select * from wf_task wt  where wt.TASK_ORDER_NO ='250808104805387612'

select * from wf_workorder ww 

select wt.FAIL_CODE ,wt.HANDLE_USER_ID  from wf_task wt where wt.TASK_ORDER_NO ='25080621085104209411'

select * from bfm_user bu where bu.USER_ID ='1447'

select * FROM wfs_param where PARAM_CODE like '%LINKNET_NEXT_NIGHT_SCHEDULE_END_TIME%'

select * FROM wfs_param where PARAM_CODE like '%endTomorrowScheduleTime%'

SELECT * FROM wfs_lk_apartment_timeslot;


UPDATE WFS_PARAM SET PARAM_VALUE = '16' WHERE PARAM_CODE = 'metersPerMinute';

select * from wfs_param wp where wp.PARAM_CODE ='metersPerMinute'

INSERT INTO oss_wfm.wfs_lk_apartment_timeslot
(ID, FIBER_NODE, JOB_TYPE, WEEK_DAY, TIME_SLOT, USER_CODES, SP_ID, BP_ID, STATE, CREATE_USER, CREATE_DATE, MODIFY_USER, MODIFY_DATE)
VALUES('2', 'DPI14500', 'LK_INSTALL', 'Senin,Selasa,Rabu,Kamis,Jumat,Sabtu,Minggu', '22:00-08:00', 'Ada1702393319,L_Crew_001,250603001,Ada1717036117', 0, '-1', 'A', 1, '2025-03-24 08:10:29', 1, '2025-03-24 08:10:31');

select * from dev_opb.opb_notification on2 


select * from wf_workorder_attr wwa where wwa.WORKORDER_NO ='IN000000987'


-- DOCUMENT_NEED_REVISED 按钮展示出来的脚本

INSERT INTO wf_lk_xl_status

(ID, REQUEST_NO, WORKORDER_NO, STATUS, REMARK, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE, SHARDING_KEY, SHARDING_CODE, PARTITION_ID)

VALUES('20250811145902', 'L20250811IN02', 'IN000001036', 'DOCUMENT_NEED_REVISED', '', 'A', '2025-08-11 10:42:08', 1, 1, '2025-08-11 10:42:08', 'L20250811IN02', NULL, NULL);

select * from wf_lk_xl_status where STATUS  ='DOCUMENT_NEED_REVISED'

select * from wf_lk_questionare_result where QUESTION_ID = '250812165805558203' and attr_code = 'MaterialNameDispName';

select * from wf_lk_questionare where TASK_ORDER_NO ='250812165305557818'

select * from wf_appointment wa where wa.EXT_APPOINT_NO  ='D_250814161405646218'  D_250813105129701156 -8 19-20 D_250813105129701119 -7  18-19 D_250813105029701079 -6 17-18

select * from  wf_appointment_pt where EXT_APPOINT_NO ='D_250814161405646218'




SELECT
	WFR.REQUEST_NO REQUEST_ID,
	DATE_FORMAT(WFR.CREATE_DATE, '%Y-%m-%d %H:%i:%s') CREATE_DATE,
	WFR.CREATE_USER,
	WFR.AUDIT_USER,
	AUDIT_REMARK APPROVAL_REMARK,
	WFR.FEEDBACK_REMARK,
	WFR.REQUEST_TYPE,
	(
	SELECT
		WASD.DISPLAY_NAME
	FROM
		WFS_ATTR_STATIC_DATA WASD
	WHERE
		WASD.STATE = 'A'
		AND WASD.attr_code = 'WF_FIELD_REQUEST|REQUEST_TYPE'
		AND WASD.VALUE_CODE = WFR.REQUEST_TYPE) REQUEST_TYPE_NAME,
	WFR.REQUEST_REMARK REQUEST_REMARK,
	WFR.AUDIT_RESULT,
	(
	SELECT
		WASD.DISPLAY_NAME
	FROM
		WFS_ATTR_STATIC_DATA WASD
	WHERE
		WASD.STATE = 'A'
		AND WASD.attr_code = 'WF_FIELD_REQUEST|AUDIT_RESULT'
		AND WASD.VALUE_CODE = WFR.AUDIT_RESULT) AUDIT_RESULT_NAME,
	WFR.REQUEST_STATUS,
	(
	SELECT
		WASD.DISPLAY_NAME
	FROM
		WFS_ATTR_STATIC_DATA WASD
	WHERE
		WASD.STATE = 'A'
		AND WASD.attr_code = 'WF_FIELD_REQUEST|REQUEST_STATUS'
		AND WASD.VALUE_CODE = WFR.REQUEST_STATUS) REQUEST_STATUS_NAME,
	WFR.CREATE_USER REQUEST_USER_ID,
	DATE_FORMAT(WFR.CREATE_DATE, '%Y-%m-%d %H:%i:%s') REQUEST_TIME,
	CASE
		WHEN WFR.REQUEST_STATUS != 'I' THEN DATE_FORMAT(WFR.MODIFY_DATE, '%Y-%m-%d %H:%i:%s')
		ELSE ''
	END AS AUDIT_TIME,
	CASE
		WHEN WFR.REQUEST_TYPE = 'RETURN' THEN (
		SELECT
			WTR.LOG_MSG
		FROM
			WF_TASK_RESULT WTR
		WHERE
			WTR.TASK_ORDER_NO = WFR.TASK_ORDER_NO
			AND WTR.LOG_ID = WFR.PARAMS )
		ELSE WFR.PARAMS
	END AS PARAMS,
	WFR.REASON_CODE,
	WFR.REASON_NAME,
	DATE_FORMAT(WFR.PLAN_START_DATE, '%Y-%m-%d %H:%i:%s') PLAN_START_DATE,
	DATE_FORMAT(WFR.PLAN_END_DATE, '%Y-%m-%d %H:%i:%s') PLAN_END_DATE,
	WFR.ATTR1,
	WFR.ATTR2,
	WFR.ATTR3,
	WFR.ATTR4,
	WFR.ATTR5
FROM
	WF_FIELD_REQUEST WFR
WHERE
	WFR.STATE = 'A'
	AND WFR.BUSI_NO = 'QUA20250812066012'
	AND WFR.REQUEST_TYPE = 'ADD_TEAM'
ORDER BY
	CREATE_DATE desc
	
	
select t.BUSI_NO ,t.* from WF_FIELD_REQUEST t WHERE
	STATE = 'A'
	AND TASK_ORDER_NO  = ''
	AND REQUEST_TYPE = 'ADD_TEAM';

select * from wf_lk_xl_status where WORKORDER_NO ='IN000000427'


select * from wf_shifts ws where 

select * from wfs_shift_type wst 


-- 任务单调度失败的查询条件；

select
	wt.TASK_ORDER_NO ,
	wt.FAIL_CODE ,
	wt.HANDLE_USER_ID ,
	wt.PLAN_ARRIVAL_TIME,
	wt.*
from
	wf_task wt
where
	wt.TASK_ORDER_NO = '250821173906201572'  1654
	
select t.EXT_APPOINT_NO,t.LAST_APPOINT_TIME ,t.EXCEPTION_DATE ,t.* from wf_task t where TASK_STATUS = 'S002'and t.TASK_ORDER_NO ='250820152200394600' order by EXT_APPOINT_NO desc;


select * from wfs_territory wt where wt.TERRITORY_id = '1000001' like '%lian%' 435000  585000


select * from wfs_team wt where wt.TEAM_CODE like 'ATP Bali%'

select * from wfs_team_type wtt 

select te.RELA_RESOURCE_ID ,te.* from wfs_territory_member te where te.RELA_RESOURCE_ID  ='36'

select * from 


select * from wf_task_process_attr wtpa where wtpa.ATTR_CODE ='#STATUS' and TASK_ORDER_NO ='250815171329848357'

select wt.ACCEPT_DATE ,wt.IS_ASSIGN ,wt.FAIL_CODE ,wt.HANDLE_USER_ID ,wt.EXCEPTION_DATE ,wt.* from wf_task wt where wt.TASK_ORDER_NO ='250818173229980099'

select * from bfm_user bu where bu.USER_ID ='1671'

select * from wf_cache_reload wcr 

select * from OSS_OPB.OPBS_TRIGGER_EXEC where TOPIC = 'WFM_DEAL_SAMEDAY_TASK_JOB';

select * from wfs_lk_apartment_timeslot wlat 

SELECT * FROM WFS_PARAM WHERE PARAM_CODE = 'defaultTravelDuration'

select * from wf_lk_skill_mapping where SKILL_ID ='9'

select * from wfs_skill ws where ws.SKILL_ID in ('1500','8') 567000

INSERT INTO oss_wfm.wf_lk_skill_mapping
(MAPPING_ID, SKILL_ID, TASK_CODE, NETWORK_TYPE, DROP_CABLE, SP_ID, BP_ID, STATE, CREATE_USER, CREATE_DATE, MODIFY_USER, MODIFY_DATE)
VALUES('100095', 567000, 'test11', 'FTTH', 'N', NULL, '', 'A', 1, '2025-07-08 17:31:13', 1, '2025-07-08 17:31:13');


select * from wfs_territory_member wtm 

select * from wf_appointment wa where wa.EXT_APPOINT_NO ='D_250820103630041148'

select * from wfs_team wt where wt.TEAM_CODE like '%lian%' P=1507 S=1554

select * from wfs_param wp where wp.PARAM_CODE like '%SpentLimit%'

select * from bfm_user bu where bu.USER_ID ='1671'

select  USER_ID from bfm_user_role t where t.ROLE_ID = (select role_id from bfm_role t where t.ROLE_CODE = 'CHC_ROLE_DISPATCH')

select * from bfm_user bu where bu.USER_ID in (select  USER_ID from bfm_user_role t where t.ROLE_ID = (select role_id from bfm_role t where t.ROLE_CODE = 'CHC_ROLE_DISPATCH'))

select * from bfm_user bu where bu.USER_ID in (select user_id  from opb_notification where notification_type = 'LK_SAMEDAY' and description ='IN000000381' order by create_date desc )

select * from bfm_user bu where bu.USER_CODE ='AVA1' 2089 

select * from bfm_user_role t where t.ROLE_ID = 1649

select user_id  from opb_notification where notification_type = 'LK_SAMEDAY' and description ='IN000000381' order by create_date desc 

-- Action Taken:   

select * from ln_ofs_base_data_detail_device

select * from of_trace_details otd where otd.REQUEST_NO ='CTT20250826213006' and otd.FIELD_CODE like '%category%'

select * from wf_task wt 

SELECT distinct attr.ATTR_VALUE FROM WF_TASK_ATTR_HIS ATTR WHERE ATTR.ATTR_CODE = 'WO_ITEM' AND ATTR.ATTR_VALUE ?

select * from wfs_status ws 

select * from wf_workorder_attr wwa where wwa.WORKORDER_NO ='IN000017451'

-- crew 审批表，逻辑中判断如果是A代表审批通过则表WF_LK_CREW_IMPORT_DTL中的status=2 否则为1；WF_FIELD_REQUEST是用来记录所有的request内容；

select * from WF_FIELD_REQUEST where EXT_BUSI_NO ='OBS20250828219004'

select * from WF_LK_CREW_IMPORT_DTL order by create_date desc;

select * from wf_workorder_attr where WORKORDER_NO ='IN000017700' and ATTR_CODE='simcardQty';

select * from wfs_status ws 

-- servCo派单关系表

select * from WFS_LK_CONTRACTOR_RELA

INSERT INTO oss_wfm.wfs_lk_contractor_rela
(RELA_TYPE, RELA_CODE, CONTRACTOR, STATE, CREATE_USER, CREATE_DATE, MODIFY_USER, MODIFY_DATE)
VALUES('fiberNode', 'DPL33900', 'lianskyTerritory_bekasiB06_C', 'A', 1, '2025-08-30 19:21:04', 1, '2025-08-30 19:21:04');

INSERT INTO oss_wfm.wfs_lk_contractor_rela
(RELA_TYPE, RELA_CODE, CONTRACTOR, STATE, CREATE_USER, CREATE_DATE, MODIFY_USER, MODIFY_DATE)
VALUES('servCo', '666', 'lianskyTerritory_bekasiB06_C', 'A', 1, '2025-08-30 16:46:27', 1, '2025-08-30 16:46:27');

select distinct wwa.WO_ITEM  from wf_workorder wwa where wwa.ATTR_VALUE ='IN'

select wa.TEAM_ID  from wf_appointment wa where wa.EXT_APPOINT_NO ='D_250830144331577866'

select
	*
from
	wfs_team wt
where
	wt.TEAM_ID =(
	select
		wa.TEAM_ID
	from
		wf_appointment wa
	where
		wa.EXT_APPOINT_NO = 'D_250830145431578461');

select wt.WORKORDER_NO ,wt.* from wf_task wt where wt.FIELD_SERVICE_CODE ='LK_INSTALL' and wt.WORKORDER_NO like '%L2025%' order by WORKORDER_NO  desc;

select * from wfs_skill_catalog wsc 

select * from wfs_skill ws 

select * from wf_zone wz where wz.ZONE_NAME in ('test1','test2')

select * from wfs_territory wt where wt.TERRITORY_NAME in ('test1','test2')


select * from wf_task_biz_inst where BIZ_CODE ='EQUPROCESS' and TASK_ORDER_NO ='250829150931541418'

select * from wf_lk_job_inst where 



select * from wf_task wt where

select
 t.COMPLETE_type ,
	t.HANDLE_USER_ID ,
	t.FAIL_CODE ,
	t.*
from
	wf_task t
where
	t.TASK_ORDER_NO in ('250901183207313702');

SELECT
	*
FROM
	bfm_user
WHERE
	USER_id IN (
		SELECT t.HANDLE_USER_ID
		FROM wf_task t
		WHERE t.TASK_ORDER_NO IN ('250901161831639222')
	);




select
	t.BUSI_NO
from
	wf_lk_job_inst_his t
where
	t.BUSI_NO = '250830164131580697'
union all

select
	t.BUSI_NO
from
	wf_lk_job_inst t
where
	t.BUSI_NO = '250830165131581074';

select
	t.CREATE_DATE ,
	t.*
from
	oss_moa.ma_message t
where
	t.RECEIVER = 1447;



select wt.SCHEDULE_DATE ,wt.HANDLE_USER_ID ,wt.* from wf_task wt  where wt.WORKORDER_NO in('Survey000017857','QC000017856');


SELECT * from wfs_status


select tt.TRAVEL_DISTANCE_LIMIT,tt. * from wfs_territory tt where  tt.TERRITORY_CODE like '%liansky%'


-- 针对SRI 的单子如果是预约单action_type = 1 且 task_status = S001 ||  S003 则将 schedule_date和 deadline （exception_date）小于当天时间的值修改为当天时间；
select
	wt.schedule_date ,
	wt.EXCEPTION_DATE ,
	wt.TASK_STATUS,
	wt.action_type ,
	wt.FIELD_SERVICE_CODE,
	wt.*
from
	wf_task wt
where
	wt.FIELD_SERVICE_CODE in ('LK_SRI')
	and wt.TASK_STATUS in ('S001', 'S003')
	and wt.ACTION_TYPE = 1;

-- 针对SRI 的单子如果是预约单action_type = 0且 task_status = S001  则将 schedule_date和 deadline （exception_date）小于当天时间的值修改为当天时间；

select
	wt.schedule_date ,
	wt.EXCEPTION_DATE,
	wt.action_type ,
	wt.TASK_STATUS,
	wt.FIELD_SERVICE_CODE,
	wt.*
from
	wf_task wt
where
	wt.FIELD_SERVICE_CODE in ('LK_SRI')
	and wt.TASK_STATUS in ('S001')
	and wt.ACTION_TYPE = 0 ;

-- 针对TC dummy的单子task_status = S001 ||  S000 则将 schedule_date和 deadline （exception_date）小于当天时间的值修改为当天时间；

select
	wt.schedule_date ,
	wt.EXCEPTION_DATE,
	wt.TASK_STATUS ,
	wt.FIELD_SERVICE_CODE,
	wt.*
from
	wf_task wt
where
	wt.FIELD_SERVICE_CODE in ('LK_TCD')
	and wt.TASK_STATUS in ('S001', 'S000');




select * from oss_opb.OPBS_TRIGGER_EXEC where TRIGGER_ID ='WF_DEAL_SCHDULE_FAIL'

select wt.handl * from wf_task wt where request_no='CTT20250902819533'

select * from wf_lk_skill_mapping where TASK_CODE = '32'

select * from wfs_skill where skill_id in ('23','19') 639000 639001

select * from wfs_territory_region where user_territory_id ='98'

select * from wf_zone where zone_id='98' 1000034

select * from wfs_territory where territory_id ='1000034'

-- 查询预约信息，

select
wa.EXT_APPOINT_NO ,
	wa.*
from
	wf_appointment wa
where
wa.EXT_APPOINT_NO=	
( 
	select
		wlpa.EXT_APPOINT_NO
	from
		wf_lk_pre_appoint wlpa
	where
		wlpa.TASK_ORDER_NO = '250905212932201209' );

	select
*
	from
		wf_lk_pre_appoint wlpa
	where
		wlpa.TASK_ORDER_NO = '250904180907467755'
		
		INSERT INTO oss_wfm.wf_lk_pre_appoint
(REQUEST_NO, TASK_ORDER_NO, EXT_APPOINT_NO, APPOINT_NO, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE, SHARDING_KEY, SHARDING_CODE, PARTITION_ID)
VALUES('L20250904IN24', '250904180907467755', 'D_250904180807467740', '250904180807467740', 'A', '2025-05-17 15:42:50', NULL, NULL, '2025-05-18 01:00:00', 'L20250904IN24', NULL, NULL);



select * from wfs_crew_infor wci where wci.CREW_ID ='1438' 1438 2265

select * from bfm_user bu where 

select
	wt.APPOINT_NO,
	wt.CREW_ID ,
	wt.HANDLE_USER_ID ,
	wt.SCHEDULE_DATE ,
	wt.FAIL_CODE ,
	wt.EXCEPTION_DATE ,
	wt.ATTR_VALUE1 ,
	wt.*
from
	wf_task wt
where
	wt.TASK_ORDER_NO = '250905221932202334'

-- sameday的定时任务

select * from OSS_OPB.OPBS_TRIGGER_EXEC where TOPIC = 'WFM_DEAL_SAMEDAY_TASK_JOB';


-- sameday单号：

-- user 250904162631902783
-- crew 250904164731942210
-- 未调度 250904165831959322

-- 250904180907467755


SELECT oq.merge_flag,oq.* FROM of_request oq where oq.REQUEST_NO ='CTT20250905269503' 

SELECT oq.merge_flag,oq.* FROM of_request oq where oq.REQUEST_NO ='QUA20250905270500'

-- document revise 按钮 如果想要展示需要按照下面的脚本插入数据（这个数据是模拟对端系统给出反馈后系统在数据库中存储对应的数据）需要complete的单子才可以；
select * from wf_lk_xl_status where REQUEST_NO ='L20250901IN03';

INSERT INTO wf_lk_xl_status

(ID, REQUEST_NO, WORKORDER_NO, STATUS, REMARK, STATE, CREATE_DATE, CREATE_USER, MODIFY_USER, MODIFY_DATE, SHARDING_KEY, SHARDING_CODE, PARTITION_ID)

VALUES('202509081416002', 'L20250901IN03', 'IN000018002', 'DOCUMENT_NEED_REVISED', '', 'A', '2025-09-08 10:42:08', 1, 1, '2025-09-08 10:42:08', 'SR1750822280', NULL, NULL);









