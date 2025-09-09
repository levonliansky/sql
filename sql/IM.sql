select* from im_device where device_id='250506100120394';
select * from im_port where device_id='250506101335146' and  service_id='V00009-335';  TBN-NC-01
select * from IM_IMPACT_ANALYSIS_DEV_DETAIL;
select * from IM_BRIM_CUSTMASTER;





select * from im_device where device_id in(select device_id from im_port where service_id is not null);



select *  from im_device where name in ('DPI14500');  
select * from im_device where device_id='250609190115851';
select * from im_device where ADDRESS_ID is not null;
select * from im_device where RES_SPEC_ID ='CM_AMP';

select * from im_port where device_id='250506101335153' and  service_id='P00094-227';
select * from IM_IMPACT_ANALYSIS_DEV_DETAIL where ;
select * from IM_BRIM_CUSTMASTER;
select * from im_fibernode where device_id='250609190115673'; 
select * from im_site where site_id='00100004';


SELECT DISTINCT B.SERVICE_ID SERVICE_ID 
 FROM im_device A,
 im_port B           
WHERE A.DEVICE_ID = B.DEVICE_ID ;

select * from im_device where device_id in(select device_id from im_port where service_id is not null);

-- 查找设备类型为fibernode的设备
select * from im_device a, im_dev_2_dev b where a.device_id=b.device_id and a.RES_SPEC_ID ='CM_FN'  ;
-- 修改SCA为W08
select * from im_fibernode where device_id='250609190115761';
-- 修改unit id为85（dev）
select * from im_device where device_id='250609190115761';

-- of_request_resource ne_id 网元 
-- customer_accout 相关网元
select
	A.DEVICE_ID NE_ID ,
	a.CONTRACT_ACCOUNT
from
	IM_IMPACT_ANALYSIS_DEV_DETAIL A,
	IM_BRIM_CUSTMASTER B
where
	A.CONTRACT_ACCOUNT = B.CONTRACT_ACCOUNT;

-- service_id 相关网元
select
	A.DEVICE_ID NE_ID ,
	B.CONTRACT_ACCOUNT
from
	IM_IMPACT_ANALYSIS_DEV_DETAIL A,
	IM_BRIM_CUSTMASTER B
where
	A.CONTRACT_ACCOUNT = B.CONTRACT_ACCOUNT and a.DEVICE_ID =250609190523797;

-- 根据规格映射接入方式
-- "OLT", "OCC", "SPLITTER", "ODB", "ONT"=》FTTH
-- "CM_CMTS", "CM_FN", "PWR_DEV", "CM_AMP", "CM_NT"=》HFC
-- Amplifier	CM_AMP
-- Fibernode  	CM_FN
-- FDT	OCC
-- FAT	ODB

select * from im_device where device_id='250609190106722';  
select * from im_device where device_id='250609191306300'; 

-- 查找fibernode下有多个amplifier
select a.DEVICE_ID ,b.FULL_NAME ,count(1) as num  from  im_dev_2_dev  a ,im_device b,im_device c
where a.DEVICE_ID =b.DEVICE_ID  and b.RES_SPEC_ID ='CM_FN'
and a.RELA_DEVICE_ID =c.DEVICE_ID and c.RES_SPEC_ID ='CM_AMP' group by a.DEVICE_ID  having num>1;

select * from im_dev_2_dev  a ,im_device b where a.RELA_DEVICE_ID =b.DEVICE_ID  and b.RES_SPEC_ID ='CM_AMP' and a.device_id='250609190115761'

-- 根据Customer Account获取OLT,FDT,Splitter,FAT,ONT, CMTS,Fiber Node,Amplifier,Cable Modem的用户资源设备（CTT用到）
select id.FULL_NAME , iiadd.* from im_impact_analysis_dev_detail iiadd,im_device id  where iiadd.DEVICE_ID =id.DEVICE_ID and iiadd.CONTRACT_Account='12663614';
select * from IM_BRIM_CUSTMASTER where CONTRACT_Account='L20250903CA02';
select * from im_impact_analysis_dev_detail where device_id in ('250609191283043','250609191283044','250609191283045');
select * from im_impact_analysis_dev_detail where CONTRACT_Account='L20250902CA02';


select * from im_fibernode if2 where sca is null;
select * from im_occ where sca is null;

select * from oss_im.im_dev_2_dev idd  

select * from im_device id where id.DEVICE_ID in('250609190446231','250609190588013')



-- 关于修改fibernode 对应的经纬度信息,目前的经纬度信息有三种，1、客户的经纬度（直接发送结果）2、设备的经纬度（即fibernode的经纬度）3、站点的经纬度（finbernode所在站点的经纬度）



    
 -- 修改fibernode 设备的经纬度
 select id.LATITUDE ,id.LONGITUDE ,id.* from IM_device id where id.FULL_NAME ='ASL17100'
 
 

-- 代码中查询经纬度信息的脚本，这是针对从站点查询经纬度信息；  -7.800510000000  110.353839000000   106.779309000000 -6.291800000000
select
	B.LONGITUDE,
	B.LATITUDE ,
	B.RT ,
	B.RW,
	A.*
from
	IM_HOUSEMASTER A
left join IM_HP_ADDRESS B on
	A.ADDRESS_ID = B.ADDRESS_ID
where
	A.SITE_ID = '01233636'
B.LONGITUDE ='110.353839'

select ia.longitude,ia.* from IM_HP_ADDRESS ia where  LONGITUDE like '%110.353839%'

select
	ia.LONGITUDE,
	ia.LATITUDE ,
	ia.*
from
	im_hp_address ia
where
	ia.ADDRESS_ID =(
	select
		ih.ADDRESS_ID
	from
		im_housemaster ih
	where
		ih.SITE_ID = '00100004' );

select ih.ADDRESS_ID  from im_housemaster ih where ih.SITE_ID ='01233636' 
	
-- 通过设备查找对应的site  ?

select * from im_housemaster ih where ih.FIBERNODE ='DKG19000'  

select * from im_site is2 where is2.FULL_NAME ='DKG19000'


