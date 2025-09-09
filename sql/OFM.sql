select * from of_request or2 where request_no='IPOI20250813071021' order by CREATE_DATE asc;  
select * from of_request or2 where request_no='CTT20250717569004';
select distinct or2.REQUEST_NO  from of_request or2 where oper_state='-3' and or2.PROCESS_NO ='OFM_001749250410150300000548';

select owo.WORKORDER_NO ,owo.WORKORDER_STATE,owo.STATE  ,oper_state from of_work_order owo where request_no='IPOI20250813071021' ;
select * from of_work_order owo where request_no='IPOI20250812563502' ;
-- 工单异常状态WORKORDER_STATE ='-1' oper_state='-3'
select * from of_work_order where WORKORDER_STATE ='-1';
select *from ln_of_request_ctt lorc where request_no='OUT20250227063510';
-- -- 分派规则
select* from ln_ofs_assign_rule_range_ctt loarrc;


-- 配置
-- Root Cause relate to RCA
-- Action Relate to Root Cause
select* from ofs_base_data_aep where ofs_base_data_aep.DATA_CODE  ='ACTIVITY';  -- RCA
select* from ofs_base_data_aep where ofs_base_data_aep.DATA_CODE  ='ACTIVITYCOFEEDER/SUBFEEDER';  -- Root Cause 
select* from ofs_base_data_aep where ofs_base_data_aep.DATA_CODE  ='CHANGEPORT';  -- action
select* from ofs_base_data_aep where ofs_base_data_aep.DATA_CODE  ='B09';  
INSERT INTO ofs_base_data_aep (SM_TABLE_ENAME,SM_FIELD_ENAME,DATA_CODE,DATA_NAME,COMMENTS,SM_ORDER,RELA_DATA_CODE,BP_ID,DATA_CODE_UNIQUE,RELA_DATA_CODE_UNIQUE) VALUES
	 ('LinknetPublic','INBOUND_CODE','353','INTERNET-COMPLAINT-10 COM INT SLOW-Speed Internet Slow Problem',NULL,1,NULL,NULL,'LinknetPublic_InboundCode_3531',NULL);

select * from ofs_base_data_aep obda where obda.SM_FIELD_ENAME like '%CUSTOMER_TYPE%';

delete from  ofs_base_data_aep where DATA_CODE='B09';
INSERT INTO ofs_base_data_aep (SM_TABLE_ENAME,SM_FIELD_ENAME,DATA_CODE,DATA_NAME,COMMENTS,SM_ORDER,RELA_DATA_CODE,BP_ID,DATA_CODE_UNIQUE,RELA_DATA_CODE_UNIQUE) VALUES
	 ('LinknetPublic','PILOTING_AREA','B09','B09',NULL,NULL,NULL,NULL,'Ln_PilotingArea_B09',NULL);

delete from  ofs_base_data_aep where DATA_CODE='W08';
INSERT INTO oss_ofm.ofs_base_data_aep
(SM_TABLE_ENAME, SM_FIELD_ENAME, DATA_CODE, DATA_NAME, COMMENTS, SM_ORDER, RELA_DATA_CODE, BP_ID, DATA_CODE_UNIQUE, RELA_DATA_CODE_UNIQUE, create_user, create_date, modify_user, modify_date, create_user_name, modify_user_name)
VALUES('LinknetPublic', 'PILOTING_AREA', 'W08', 'W08', NULL, 304, NULL, NULL, 'Ln_PilotingArea_W08', NULL, 1, '2025-07-15 14:18:31', 1, '2025-07-15 14:18:31', NULL, NULL);



select * from ofs_base_data_aep where ofs_base_data_aep.SM_TABLE_ENAME   like '%FUNCTION%';  

	
select* from bfm_user where user_name='Ada1714575711_edit';
select * from bfm_staff where staff_name='admin';
select * from bfm_org bo where org_id=;
select* from bfm_staff_org where staff_id=1;

select* from of_workorder_trace_details owtd where request_no='OUT20250522564503';
select* from oss_opb.opb_msg_inst_attachment where msg_id ='250725193226495719' 
select* from oss_opb.opb_msg_inst where msg_id ='250725193226495719'

select * from of_trace_details otd where request_no like 'CTT20250819125504%' and field_code like '%customer%'  order by CREATE_DATE  asc  ; 
select * from of_trace_details otd where request_no like 'IPOI20250611893502%' and field_code like '%Root%'  order by CREATE_DATE  asc  ; 

select* from of_trace_details otd where request_no='CTT20250719574503' and field_code like '%sub%' ;  

-- 分派规则表 
select * from ln_ofs_assign_rule_range_ctt loarrc where loarrc.RULE_ID ='2025041116430200';  
select * from ofs_process_workorder_type opwt where opwt.ACTIVITY_NO like '%CTT_PROCESS%';


INSERT INTO oss_ofm.ofs_process_workorder_type
(PROCESS_NO, PROCESS_VERSION, SEQ, ACTIVITY_ID, WORKORDER_TYPE, RULE_ID, STATE, CREATE_DATE, CREATE_USER, ACTIVITY_NO)
VALUES('OFM_001749250410150300000548', '1.0', 0, '001807250410152500000000', '363011', '2025041116430200', 'A', '2025-04-11 16:43:02', 1, 'CTT_PROCESS');


select* from of_trace_details otd where field_code like '%TMFID%' and field_value='TS';  
select* from of_trace_details otd where field_code like '%casetype%' and field_value='N';
update of_trace_details set field_value='Video+InternetLostService' where request_no='OUT20250517464508' and field_code='Symptom';

-- mq消息表  REPLACEONTADAPTOR
select * from oss_ofm.of_request or2 where REQUEST_NO ='CTT20250801829001';
select * from oss_opb.opb_mq_msg_fail ommf where ord_no='CTT20250902819558';
-- CTT扩展表
select * from ln_of_request_ctt lorc   where request_no='CTT20250819125504';

-- outage扩展表
select* from LN_OF_REQUEST_OUTAGE where customer_account ='hrq2025051101';
select* from LN_OF_REQUEST_OUTAGE where request_no ='OUT20250811046013';

select* from ln_of_request_qua lorq  where request_no='QUA20250703263505';
select * from ln_of_request_ipoi lori where request_no='IPOI20250813071513';
select * from ln_of_request_mnt lorm  where request_no='MNT20250731388516';
select * from ln_of_request_mnt lorm  where lorm.migration_Id ='migration——080101' and state='A';


-- ״状态对应表
select* from ofs_status os where  status_code='S07002';

-- FUNCTION
select * from ofs_function where FUNCTION_DESC like '%cancel%';
select * from ofs_function where FUNCTION_ID ='F0122168';


select * from ofs_base_data_aep where SM_FIELD_ENAME like '%Service%';
-- ntt 七级联动
select * from ln_ofs_base_data_detail where request_type_code='IPOI';
-- 查找ntt的impact里的设备
select * from of_request_resource orr where request_no='QUA20250703263505';

-- CTT邮件创单白名单开关配置：为Y的时候才会开启白名单，没有开启白名单的时候所有发件人发的邮件都会创单
select * from  OFS_PARAMETER WHERE PARA_NO = 'OFM_CREMAIL_WHITELIST_SWITCH';
delete FROM OFS_PARAMETER WHERE PARA_NO = 'OFM_CREMAIL_WHITELIST_SWITCH';
INSERT INTO ofs_parameter (PARA_NO, SEQ, PARA_NAME, PARA_VALUE, PARA_TYPE, NOTES, SP_ID) VALUES ('OFM_CREMAIL_WHITELIST_SWITCH', 0, null, 'Y', null, '?ʼ???????????', 0);

-- merge关系：
select * from of_request_relate orr where orr.REQUEST_NO='OUT20250805972502';
select merge_flag  from of_request where request_no='CTT20250627866505';  -- merge flag
select* from of_trace_details otd where request_no='CTT20250627866505' and field_code like '%merge%' ;  -- MergedDate??EscalatedDate

-- 查找CTT手工分析环节超时时间
select a.response_time, a.response_limit_date, a.response_warn_date,a.create_date ,b.on_hold_date
from of_request a, ln_of_request_ctt b where a.request_no ='CTT20250529792003'
                                         and  b.request_no ='CTT20250529792003' and a.state ='A' and b.state ='A';
                                        
-- ctt邮件前缀匹配（匹配上则代表回复邮件，否则新创订单）
select * FROM OFS_PARAMETER WHERE PARA_NO = 'OFM_REEMAIL_PREFIX';
                                        
SELECT DISTINCT a.REQUEST_NO
FROM of_trace_details a
         JOIN of_trace_details b ON a.REQUEST_NO = b.REQUEST_NO
WHERE b.FIELD_CODE = 'CreateEmailAddress'
  AND b.FIELD_VALUE = ?
  AND a.FIELD_CODE = 'CreateEmailSubject'
  AND a.FIELD_VALUE LIKE CONCAT(?, '%');                                  

 
 
 select* from OFS_FUNCTION where SEARCH_TYPE is null ;
 select* from OFS_FUNCTION where FUNCTION_ALIAS like '%Cancel%'; 

SELECT * FROM OFS_PARAVALUE_LIST;
select HAPPEN_DATE  from OF_REQUEST where REQUEST_NO ='CTT20250613920006';

select * from ofs_function where FUNCTION_ID in('F0122174');
select * from OFS_FUNCTION where bp_id='SP2503082140495042';

select * from ln_ofs_base_data_default lobdd where lobdd.request_type_code ='QUA' and lobdd.system_id ='OFM';


select * from ln_ofs_base_data_default where system_id in ('OFM') and request_type_code ='QUA';

select * from bfm_user where user_code='ruby'

-- 根据wfm给的prob_code和fix_code映射rca,root cause,action
select * from ln_ofs_rca_probfix_mapping where rca_name='PIGTAIL';
select * from ln_ofs_rca_probfix_mapping where prob_code='40' and fix_code='65D';


select distinct rca from ln_ofs_rca_probfix_mapping;
select distinct root_cause  from ln_ofs_rca_probfix_mapping;


select FUNCTION_ID from oss_ofm.ofs_request_type  where REQUEST_TYPE ='202503141024449009';
select ort.FUNCTION_ID ,ort.* from oss_ofm.ofs_request_type ort where ort.REQUEST_TYPE_CODE ='IPOI';  -- A00052900010


-- 配置默认值
select * from oss_ofm.ln_ofs_base_data_default where request_type_code ='QUA' and ticket_sub_type ='None' and ln_service_type ='AllService' and symptom ='ChannelTV+InternetIntermittent';


-- 轨迹里的remark展示
select * from ofs_param_lang_change oplc where oplc.bp_id  ='SP2503082140495042';
select * from  ofs_param_lang_change where CONTENT_ID ='PD_F012203'; 
select * from  ofs_param_lang_change where CONTENT  like '%VerifyRemarks%';





select * from opb_msg_inst_attachment;
show create table  opb_msg_inst_attachment;

select * from ln_ofs_priority_grouping

select * from ln_ofs_priority_grouping lopg where lopg.request_type_code ='OUT' ;
select distinct lopg.ticket_grouping  from ln_ofs_priority_grouping lopg where lopg.request_type_code ='QUA' ;



-- AgentTypeCode配置映射
	select * from ln_ofs_account_service_ext;

INSERT INTO oss_ofm.ln_ofs_account_service_ext
(ID, customer_type, section_Dept, remark, customer_catogory, agent_code, state, create_user, create_date, modify_user, modify_date, create_user_name, modify_user_name)
VALUES('04', 'B.LIPPO MALLS', 'Enterprise Interaction', 'Account ID', 'CorporateRetail', 'EI', 'A', 1, '2025-08-07 16:19:20', 1, '2025-08-07 20:13:21', 'admin', 'admin');
INSERT INTO oss_ofm.ln_ofs_account_service_ext
(ID, customer_type, section_Dept, remark, customer_catogory, agent_code, state, create_user, create_date, modify_user, modify_date, create_user_name, modify_user_name)
VALUES('14', 'EMBASSY', 'Enterprise Interaction', 'Account ID', 'CorporateRetail', 'EI', 'A', 1, '2025-08-07 16:19:20', 1, '2025-08-07 20:13:21', 'admin', 'admin');

select * from ofs_base_data_aep where SM_TABLE_ENAME='LinknetPublic' and SM_FIELD_ENAME like '%CUSTOMER_CATEGORY%';
select * from ofs_base_data_aep where SM_TABLE_ENAME='LinknetPublic' and SM_FIELD_ENAME  like '%INBOUND%';


INSERT INTO oss_ofm.ofs_param_lang_change
(CHANGE_ID, TABLE_ENAME, COLUMN_ENAME, LANG_ID, CONTENT_ID, SEQ, CONTENT, STATE, CREATE_DATE, CREATE_USER, OPLC_ID, bp_id)
VALUES(NULL, 'OFS_FUNCTION', 'TRACE_DESCRIPTION', 'en', 'F0122168', 0, '${RESULT_REMARK}', 'A', '2025-08-12 11:19:15', 1, 12308, NULL);



select * from of_content_details where CONTENT_ID like '%250812142729667855%';
select * from  ofs_param_lang_change where;

select * from bpm_activity ba ;
 
select * from ofs_base_data_aep where SM_FIELD_ENAME   = 'CTT_ACTION';  
select * from ofs_base_data_aep where SM_FIELD_ENAME   = 'CTT_RCA';  
select * from ofs_base_data_aep where SM_FIELD_ENAME   = 'CTT_ROOT_CAUSE';  

delete from ofs_base_data_aep where SM_FIELD_ENAME   = 'CTT_ACTION';  
delete from  ofs_base_data_aep where SM_FIELD_ENAME   = 'CTT_RCA'; 
delete from  ofs_base_data_aep where SM_FIELD_ENAME   = 'CTT_ROOT_CAUSE';




select* from bfm_user bu where user_name='ruby2';


select lc.servco_id ,lc.tenant_name ,lc.* from ln_of_request_ctt lc where request_no ='CTT20250905267005'
select * from ln_of_request_ctt_his;

select ct.cancelled_date ,ct.* from oss_ofm.ln_of_request_ctt ct where request_no ='CTT20250828767010';

select * FROM of_trace_details WHERE field_code like '%TenantName%' and REQUEST_NO like 'CTT%'

select
	l.appointment_date,
	l.timeslot,
	l.appointment_no,
	l.*
from
	ln_of_request_ctt l
	where l.state ='A'
	


and
	request_no = 'CTT20250906272525';

	
	order by l.create_date desc 


select
	otd.*
from
	of_trace_details otd
where
	REQUEST_NO = 'CTT20250905269009'
	and (FIELD_CODE = 'AppointmentNo'
		or FIELD_CODE = 'appointmentDate'
		or FIELD_CODE = 'CREATE_DATE');

select * from opb_msg_inst om where om.MSG_TYPE ='email' and om.SEND_OBJ ='lianskytest@test.com' order by CREATE_DATE  desc
 

select * from ln_ofs_tenant  where tenant_name ='XL GEAR 2A'

select distinct * from ofs_base_data_aep where SM_FIELD_ENAME ='tennant'

select * from of_trace_details where  field_code like 'must%'

select * from ln_of_request_ctt lorc where 





