IF DB_ID('LOW_DB') IS NULL CREATE DATABASE LOW_DB COLLATE Korean_Wansung_CI_AS;
GO
USE LOW_DB;
GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [CM_BCD](
	[bcd_id] [varchar](20) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[bcd_no] [char](3) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[bcd_nm] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[system_sort] [char](2) COLLATE Korean_Wansung_CI_AS NULL,
	[column_nm] [varchar](30) COLLATE Korean_Wansung_CI_AS NULL,
	[note] [varchar](120) COLLATE Korean_Wansung_CI_AS NULL,
	[use_tag] [char](1) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL,
	[upt_time] [datetime] NULL,
	[upt_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [CM_BCD_ITEM](
	[bcd_id] [varchar](20) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[bcd_no] [char](3) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[sort_cd] [varchar](20) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[sort_nm] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[orderby_no] [smallint] NULL,
	[note] [nvarchar](80) COLLATE Korean_Wansung_CI_AS NULL,
	[str_val_1] [nvarchar](64) COLLATE Korean_Wansung_CI_AS NULL,
	[str_val_2] [nvarchar](64) COLLATE Korean_Wansung_CI_AS NULL,
	[date_val_1] [datetime] NULL,
	[date_val_2] [datetime] NULL,
	[num_val_1] [numeric](18, 0) NULL,
	[num_val_2] [numeric](18, 0) NULL,
	[use_tag] [char](1) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL,
	[upt_time] [datetime] NULL,
	[upt_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [CM_RESTWORD](
	[seq_no] [int] NOT NULL,
	[str_word] [varchar](40) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL,
	[include_tag] [varchar](1) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [dtproperties](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[objectid] [int] NULL,
	[property] [varchar](64) COLLATE Chinese_PRC_CI_AS NOT NULL,
	[value] [varchar](255) COLLATE Chinese_PRC_CI_AS NULL,
	[uvalue] [nvarchar](255) COLLATE Chinese_PRC_CI_AS NULL,
	[lvalue] [image] NULL,
	[version] [int] NOT NULL,
 CONSTRAINT [pk_dtproperties] PRIMARY KEY CLUSTERED 
(
	[id] ASC,
	[property] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_CHARACTER](
	[user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[a_model_id] [int] NULL,
	[a_headskin_id] [int] NULL,
	[a_bodyskin_id] [int] NULL,
	[b_model_id] [int] NULL,
	[b_headskin_id] [int] NULL,
	[b_bodyskin_id] [int] NULL,
	[ipt_time] [datetime] NULL,
	[upt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_CONN_LOG](
	[conn_no] [char](16) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NULL,
	[conn_sort] [char](1) COLLATE Korean_Wansung_CI_AS NULL,
	[login_flag] [int] NULL,
	[conn_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL,
	[ServerID] [char](4) COLLATE Korean_Wansung_CI_AS NULL,
	[comm_cpu] [varchar](100) COLLATE Korean_Wansung_CI_AS NULL,
	[comm_graphic_card] [varchar](100) COLLATE Korean_Wansung_CI_AS NULL,
	[comm_os] [varchar](100) COLLATE Korean_Wansung_CI_AS NULL,
	[comm_ram] [varchar](100) COLLATE Korean_Wansung_CI_AS NULL,
	[comm_directx] [varchar](100) COLLATE Korean_Wansung_CI_AS NULL,
	[comm_sound_card] [varchar](100) COLLATE Korean_Wansung_CI_AS NULL,
	[upt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_EQUIP](
	[user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[slot_no] [smallint] NOT NULL,
	[item_cd] [int] NOT NULL,
	[ipt_time] [datetime] NOT NULL,
	[upt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_INVEN](
	[user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[slot_no] [smallint] NOT NULL,
	[item_cd] [int] NOT NULL,
	[ipt_time] [datetime] NOT NULL,
	[upt_time] [datetime] NULL,
	[exp_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_LEVEL](
	[seq_no] [int] NOT NULL,
	[level_name] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[from_exp] [int] NULL,
	[to_exp] [int] NULL,
	[top_ratio] [numeric](8, 3) NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_LEVEL_LOG](
	[seq_no] [char](8) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[level_name] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_count] [int] NULL,
	[ipt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_MONEY_LOG](
	[seq_no] [char](8) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_id] [nvarchar](40) COLLATE Korean_Wansung_CI_AS NULL,
	[user_nick] [nvarchar](40) COLLATE Korean_Wansung_CI_AS NULL,
	[user_money] [int] NULL,
	[user_exp] [int] NULL,
	[level_name] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_RANK](
	[seq_no] [int] NOT NULL,
	[rank_name] [nvarchar](20) COLLATE Chinese_PRC_CI_AS NULL,
	[min_exp] [int] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_RESULT](
	[user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_exp] [bigint] NOT NULL,
	[user_money] [bigint] NOT NULL,
	[kill_cnt] [int] NOT NULL,
	[death_cnt] [int] NOT NULL,
	[h_kill_cnt] [int] NOT NULL,
	[h_death_cnt] [int] NOT NULL,
	[win_cnt] [int] NULL,
	[lose_cnt] [int] NULL,
	[draw_cnt] [int] NULL,
	[ipt_time] [datetime] NOT NULL,
	[upt_time] [datetime] NOT NULL,
	[level_no] [int] NULL,
	[level_name] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[max_kill_cnt] [int] NULL,
	[max_h_kill_cnt] [int] NULL,
	[user_rank] [int] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_ROOM_LOG](
	[seq_no] [char](16) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[ServerID] [char](4) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[room_no] [int] NOT NULL,
	[room_secret_flag] [tinyint] NULL,
	[join_user_count] [tinyint] NULL,
	[map_code] [tinyint] NULL,
	[time_limit] [tinyint] NULL,
	[kill_limit] [tinyint] NULL,
	[round_limit] [tinyint] NULL,
	[join_in_battle] [tinyint] NULL,
	[team_balance] [tinyint] NULL,
	[host_user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NULL,
	[host_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [GM_ServerStatus_LOG](
	[seq_no] [char](10) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[ServerID] [char](4) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[log_sort] [char](1) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_count] [int] NULL,
	[pv_count] [int] NULL,
	[uv_count] [int] NULL,
	[ipt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [MB_USR](
	[user_no] [varchar](14) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_id] [nvarchar](40) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[user_pwd] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[user_nick] [nvarchar](40) COLLATE Korean_Wansung_CI_AS NULL,
	[user_sex] [char](1) COLLATE Korean_Wansung_CI_AS NULL,
	[user_type] [int] NOT NULL,
	[login_flag] [int] NOT NULL,
	[login_time] [datetime] NULL,
	[logout_time] [datetime] NULL,
	[ipt_time] [datetime] NULL,
	[ipt_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL,
	[user_name] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[user_age] [int] NOT NULL,
	[ServerID] [char](4) COLLATE Korean_Wansung_CI_AS NULL,
	[bad_player_log] [nvarchar](200) COLLATE Chinese_PRC_CI_AS NULL
) ON [PRIMARY]

SET ANSI_PADDING ON

CREATE UNIQUE NONCLUSTERED INDEX [UQ_User] ON [MB_USR]
(
	[user_no] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
SET ANSI_PADDING ON

CREATE UNIQUE NONCLUSTERED INDEX [UQ_UserID] ON [MB_USR]
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [MG_ADMOR](
	[admor_no] [varchar](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[admor_id] [varchar](20) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[admor_pwd] [varchar](20) COLLATE Korean_Wansung_CS_AS NOT NULL,
	[admor_nm] [varchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[dept_cd] [char](3) COLLATE Korean_Wansung_CI_AS NULL,
	[use_tag] [char](1) COLLATE Korean_Wansung_CI_AS NULL,
	[note] [nvarchar](200) COLLATE Korean_Wansung_CI_AS NULL,
	[conn_time] [datetime] NULL,
	[ipt_time] [datetime] NULL,
	[upt_time] [datetime] NULL,
	[upt_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [MG_GRP](
	[grp_cd] [char](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[grp_nm] [varchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[grp_sort] [char](2) COLLATE Korean_Wansung_CI_AS NULL,
	[note] [nvarchar](200) COLLATE Korean_Wansung_CI_AS NULL,
	[member_cnt] [int] NULL,
	[use_tag] [char](1) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL,
	[upt_time] [datetime] NULL,
	[upt_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [MG_GRP_MBR](
	[grp_cd] [char](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[admor_no] [varchar](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[ipt_time] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [MG_GRP_ROLE](
	[grp_cd] [char](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[menu_cd] [char](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[read_tag] [bit] NULL,
	[write_tag] [bit] NULL,
	[ipt_time] [datetime] NULL,
	[upt_time] [datetime] NULL,
	[upt_admor_no] [varchar](5) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [MG_MENU](
	[menu_cd] [char](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[menu_sort] [varchar](3) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[menu_nm] [varchar](30) COLLATE Korean_Wansung_CI_AS NULL,
	[exec_url] [varchar](120) COLLATE Korean_Wansung_CI_AS NULL,
	[note] [nvarchar](200) COLLATE Korean_Wansung_CI_AS NULL,
	[use_tag] [char](1) COLLATE Korean_Wansung_CI_AS NULL,
	[orderby_no] [smallint] NULL,
	[ipt_time] [datetime] NULL,
	[upt_time] [datetime] NULL,
	[upt_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [MG_WLOG](
	[work_no] [char](12) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[admor_no] [varchar](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[menu_cd] [char](5) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[work_sort] [varchar](4) COLLATE Korean_Wansung_CI_AS NULL,
	[note] [varchar](200) COLLATE Korean_Wansung_CI_AS NULL,
	[http_params] [nvarchar](3000) COLLATE Korean_Wansung_CI_AS NULL,
	[ipt_time] [datetime] NULL,
	[ipt_ip_addr] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [RegistrationCode](
	[a] [nvarchar](50) COLLATE Chinese_PRC_CI_AS NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [ServerStatus](
	[ServerID] [char](4) COLLATE Korean_Wansung_CI_AS NOT NULL,
	[UserNum] [int] NULL,
	[ServerIP] [varchar](15) COLLATE Korean_Wansung_CI_AS NULL,
	[ServerPort] [int] NULL,
	[ServerPart] [int] NULL,
	[ServerName] [nvarchar](20) COLLATE Korean_Wansung_CI_AS NULL,
	[MaxNum] [int] NULL,
	[OpenStatus] [int] NULL,
	[Regdate] [datetime] NULL
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON
CREATE TABLE [sysdiagrams](
	[name] [sysname] COLLATE Chinese_PRC_CI_AS NOT NULL,
	[principal_id] [int] NOT NULL,
	[diagram_id] [int] IDENTITY(1,1) NOT NULL,
	[version] [int] NULL,
	[definition] [varbinary](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[diagram_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UK_principal_name] UNIQUE NONCLUSTERED 
(
	[principal_id] ASC,
	[name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 뷰 dbo.VW_GM_CLASS    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/
GO
CREATE VIEW [VW_GM_CLASS]
(
	bcd_id		,
	bcd_no		,
	level_cd	,
	level_nm	,
	unit_sort	,
	from_exp	,
	to_exp		,
	use_tag		,
	note		
)
AS
SELECT	bcd_id		as bcd_id	,	--
		bcd_no		as bcd_no	,	--
		sort_cd		as level_cd	,	--계급코드
		sort_nm		as level_nm	,	--계급명
		str_val_1	as unit_sort,	--계급계산단위(E:경험치범위, P:경험치&상위to_exp 퍼센트(%)만큼, C:경험치&상위 to_exp명만큼
		num_val_1	as from_exp ,	--이상
		num_val_2	as to_exp 	,	--이하
		use_tag		as use_tag	,	--사용구분(Y:사용, N:미사용
		note		as note			--설명
FROM	dbo.CM_BCD_ITEM WITH(NOLOCK)
WHERE	bcd_id	= 'GM_LEVEL'
AND		bcd_no	= '001'
/*
DROP INDEX VW_GM_LEVEL.IX_VW_GM_LEVEL_01 
CREATE UNIQUE CLUSTERED INDEX IX_VW_GM_LEVEL_01  ON VW_GM_LEVEL
(
	level_cd
) ON [PRIMARY] 
DROP INDEX VW_GM_LEVEL.IX_VW_GM_LEVEL_02 
CREATE INDEX IX_VW_GM_LEVEL_02 ON VW_GM_LEVEL
(
	from_exp, to_exp
) ON [PRIMARY]
set statistics io on
--go
set statistics time on
--go
select 	*
from 	VW_GM_LEVEL
WHERE 	from_exp <= 20
and 	to_exp 	 >= 20
--go
set statistics io off
--go
set statistics time off
--go
exec sp_lock
*/


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 뷰 dbo.VW_LEVEL    스크립트 날짜: 2005-10-15 오후 10:36:49 ******/

--drop view VW_LEVEL 

GO
CREATE  VIEW [VW_LEVEL] AS
SELECT	LG.seq_no	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '고문관'
				and seq_no = LG.seq_no
	), 0)	'고문관'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '훈련병'
				and seq_no = LG.seq_no
	), 0)	'훈련병'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '이병'
				and seq_no = LG.seq_no
	), 0)	'이병'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '일병'
				and seq_no = LG.seq_no
	), 0)	'일병'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '상병'
				and seq_no = LG.seq_no
	), 0)	'상병'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '병장'
				and seq_no = LG.seq_no
	), 0)	'병장'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '하사'
				and seq_no = LG.seq_no
	), 0)	'하사'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '중사'
				and seq_no = LG.seq_no
	), 0)	'중사'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '상사'
				and seq_no = LG.seq_no
	), 0)	'상사'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '소위'
				and seq_no = LG.seq_no
	), 0)	'소위'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '중위'
				and seq_no = LG.seq_no
	), 0)	'중위'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '대위'
				and seq_no = LG.seq_no
	), 0)	'대위'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '소령'
				and seq_no = LG.seq_no
	), 0)	'소령'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '중령'
				and seq_no = LG.seq_no
	), 0)	'중령'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '대령'
				and seq_no = LG.seq_no
	), 0)	'대령'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '준장'
				and seq_no = LG.seq_no
	), 0)	'준장'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '소정'
				and seq_no = LG.seq_no
	), 0)	'소장'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '중장'
				and seq_no = LG.seq_no
	), 0)	'중장'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '대장'
				and seq_no = LG.seq_no
	), 0)	'대장'	,
	ISNULL((
		SELECT	user_count
		FROM	GM_LEVEL_LOG
		WHERE	level_name = '원수'
				and seq_no = LG.seq_no
	), 0)	'원수'	
FROM	GM_LEVEL_LOG	LG
GROUP BY LG.seq_no




GO
SET ANSI_NULLS OFF
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.CM_BaseCD_C    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/
/******************************************************************************
   이  름 : CM_BaseCD_C
   설  명 : 기본 코드(헤더) 입력
   반환값 : 1: 성공 , -1 : 실패
   예  제 : 
   수정내역:
   Ver        		Date        	Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        	2004-11-23  	최용수           		1. 초기생성
 ******************************************************************************/
GO
CREATE        Proc [CM_BaseCD_C]
	@i_bcd_id		varchar(20)	,
	@i_bcd_nm		varchar(50)	,
	@i_Column_Nm	varchar(50)	,
	@i_note			varchar(255)	,
	@i_Use_tag		char(1)='Y'	,
	@i_System_sort	char(2)		,
	@o_bcd_no		char(3) output ,
	@o_result		int 	output
As
DECLARE	@v_bcd_No 	int		,
			@v_rowcnt	int
BEGIN
	SELECT @i_bcd_id = Upper(@i_bcd_id)
	SELECT @v_bcd_No = Convert(int, IsNull(MAX(bcd_no), 0)) + 1
	  FROM CM_BCD
	 WHERE bcd_id = @i_bcd_id
	IF @v_bcd_No > 999 BEGIN
		SELECT @o_Result = -2
		RETURN
	END 
	SELECT @o_bcd_no = Right('000' + Convert(Varchar(3), @v_bcd_No), 3)
	SELECT @i_Use_tag = Upper(@i_Use_tag)
	BEGIN TRAN
	INSERT INTO CM_BCD (
				bcd_id		,
				bcd_no		,
				bcd_Nm		,
				system_sort	,
				Column_Nm	,
				note			,
				Use_Tag	,
				Upt_Time	)
		VALUES(	@i_bcd_id		,
				@o_bcd_no		,
				@i_bcd_nm		,
				@i_system_sort	,
				@i_Column_Nm	,
				@i_note		,
				@i_Use_tag	,
				GetDate()	)
				
	SELECT @v_rowcnt = @@Rowcount
	IF (@@ERROR <> 0 AND @v_rowcnt <> 1) BEGIN
		ROLLBACK TRAN
		SELECT @o_result= -1
		RETURN
	END
	COMMIT TRAN
	SELECT @o_result=1
END


GO
SET ANSI_NULLS OFF
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.CM_BaseCD_D    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/
/******************************************************************************
   이  름 : CM_BaseCD_D
   설  명 : 기본 코드(헤더) 삭제
   주  의 : FK의 Delete Cascade옵션을 걸어서 디테일도 같이 삭제된다
   반환값 : 1: 성공 , -1 : 실패
   예  제 : 
   수정내역:
   Ver        		Date        	Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        	2004-11-24  	최용수           		1. 초기생성
 ******************************************************************************/
GO
CREATE   Proc [CM_BaseCD_D]
	@i_bcd_id		varchar(20)	,
	@i_bcd_no		char(3)		,
	@o_result		int 	output
As
DECLARE	@v_bcd_no 	int		,
			@v_rowcnt	int
BEGIN
	BEGIN TRAN
	DELETE FROM CM_BCD
	 WHERE bcd_id 	 = @i_bcd_id
	   AND bcd_no = @i_bcd_no
	
	IF (@@ERROR <> 0) BEGIN
		ROLLBACK TRAN
		SELECT @o_result= -1
		RETURN
	END
	COMMIT TRAN
	SELECT @o_result=1
END


GO
SET ANSI_NULLS OFF
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.CM_BaseCD_R    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/
/***************************************************
 * 작성자 : 최용수.
 * 작성일 : 2004.11.23(화)
 * 내  용 : 분류항목명리스트를 반환한다.
 * 반환값 : 레코드셋
 ***************************************************/
GO
CREATE       Proc [CM_BaseCD_R]
	@i_bcd_id		varchar(20)		,
	@i_bcd_no	char(3)			
As
BEGIN
	SELECT @i_bcd_id = Upper(@i_bcd_id)
	 SELECT SORT_CD, SORT_NM 
	   FROM CM_BCD_ITEM
	  WHERE bcd_id 		= @i_bcd_id
		AND bcd_no		= @i_bcd_no
		AND USE_TAG		= 'Y'
	  ORDER BY orderby_NO ASC, SORT_CD ASC
END


GO
SET ANSI_NULLS OFF
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.CM_BaseCD_U    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/
/******************************************************************************
   이  름 : CM_BaseCD_U
   설  명 : 기본 코드(헤더) 수정
   반환값 : 1: 성공 , -1 : 실패
   예  제 : 
   수정내역:
   Ver        		Date        	Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        	2004-11-23  	최용수           		1. 초기생성
 ******************************************************************************/
GO
create        Proc [CM_BaseCD_U]
	@i_bcd_id		varchar(20)	,
	@i_bcd_no		char(3)		,
	@i_bcd_Nm		varchar(50)	,
	@i_system_sort	char(2)		,
	@i_Column_Nm	varchar(50)	,
	@i_note			varchar(255),
	@i_Use_Tag		char(1)='Y'	,
	@o_result		int 	output
As
DECLARE	@v_bcd_no 	int		,
			@v_rowcnt	int
BEGIN
	BEGIN TRAN
	SELECT @i_Use_Tag = Upper(@i_Use_Tag)
	SELECT @i_bcd_id = Upper(@i_bcd_id)
	UPDATE	CM_BCD SET
			bcd_Nm		= @i_bcd_Nm	,
			system_sort	= @i_system_sort	,
			Column_Nm	= @i_Column_Nm,
			note			= @i_note	,
			Use_Tag	= @i_Use_Tag	,
			Upt_Time	= GetDate()
	WHERE	bcd_id 		= @i_bcd_id
	  AND 	bcd_no	 	= @i_bcd_no
	SELECT @v_rowcnt = @@Rowcount
	IF (@@ERROR <> 0 AND @v_rowcnt <> 1) BEGIN
		ROLLBACK TRAN
		SELECT @o_result= -1
		RETURN
	END
	COMMIT TRAN
	SELECT @o_result=1
END


GO
SET ANSI_NULLS OFF
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.CM_BaseNm_R    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/

/***************************************************
 * 작성자 : 최용수.
 * 작성일 : 2004.11.23(화)
 * 내  용 : 분류항목명을 반환한다.
 * 반환값 : 1:성공.
 *		  -1:실패.
 ***************************************************/
GO
Create           Proc [CM_BaseNm_R]
	@I_bcd_id		varchar(20)			,
	@i_bcd_no		char(3)				,
	@i_Sort_Cd		varchar(20)			,
	@o_sort_Nm		varchar(50)	output	,
	@o_result		int 			output
As
DECLARE	@v_rowcnt			int
BEGIN
	SELECT @i_bcd_id = Upper(@i_bcd_id)
	 SELECT	@o_Sort_Nm	= sort_nm
	   FROM CM_BCD_ITEM
	  WHERE	bcd_id 		= @i_bcd_id
	 	AND	bcd_no 		= @i_bcd_no
	 	AND Sort_Cd		= @i_Sort_Cd
	SELECT @v_rowcnt = @@Rowcount
	IF (@@ERROR <> 0 AND @v_rowcnt <> 1) BEGIN
		SELECT @o_result= -1
		RETURN
	END
	SELECT @o_result=1
END



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.CM_RESTWORD_Cnt_R    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/



/******************************************************************************
   이  름 : CM_RESTWORD_Cnt_R
   설  명 : 금지단어 갯수 읽어오기.
   반환값 : 	
   예  제 : 
   수정내역:
   Ver        	Date        	Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-14  	채성영         	1. 초기생성
 ******************************************************************************/
GO
CREATE  PROCEDURE [CM_RESTWORD_Cnt_R]
	@i_SearchString     	varchar(50)	,
	@o_row_cnt      	int		output
AS

BEGIN
	SELECT @o_row_cnt = count(seq_no)
	FROM CM_RESTWORD  WITH (NOLOCK)	
	WHERE str_word like '%' + @i_SearchString+ '%'
END






GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.CM_RESTWORD_CUD    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/




/******************************************************************************
   이  름 : CM_RESTWORD_CUD
   설  명 : 아이디 금지단어 등록/수정/삭제
   반환값 : 	0 : 성공.
   (o_result)	-1: 이미 등록된 단어(등록시)
		-2: 등록 오류
		-3: 글정보오류
		-4: 수정오류
		-5: 삭제오류
		-6: 이미 등록된 단어(수정시)
   예  제 : 
   수정내역:
   Ver        	Date        	Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-14  	채성영         	1. 초기생성
 ******************************************************************************/
GO
CREATE PROCEDURE [CM_RESTWORD_CUD] 
	@i_seq_no		int				,--일련번호
	@i_str_word		varchar(40)			,--금지단어
	@i_mode			varchar(6)			,--처리구분(insert/edit/delete)
	@i_include_tag		char(1)				,--포함문자허용여부(Y/N)
	@o_seq_no		int			output	,--등록후일련번호
	@o_result		int			output	--반환값
AS
	
BEGIN
DECLARE @v_cnt	int
BEGIN TRANSACTION

	-- 등록
	IF @i_mode = 'insert'
	BEGIN
		SELECT @v_cnt = count(seq_no)
		FROM CM_RESTWORD WITH(NOLOCK)
		WHERE str_word = @i_str_word

		If @v_cnt > 0 
		BEGIN
			ROLLBACK TRANSACTION
			SELECT @o_Result = -1	-- 이미 등록된 단어
			RETURN
		END

		SELECT @o_seq_no = ISNULL(Max(seq_no), 1) + 1
		FROM CM_RESTWORD WITH(NOLOCK)
	
		INSERT INTO CM_RESTWORD(seq_no		,
					str_word	,
					include_tag	,
					ipt_time	)
		VALUES(	@o_seq_no	,
			@i_str_word	,
			@i_include_tag	,
			GetDate()	)

		IF @@ERROR<>0 or @@ROWCOUNT<>1
		BEGIN
			ROLLBACK TRANSACTION
			SELECT @o_Result = -2	-- 등록 오류
			RETURN
		END

	END
	ELSE
	BEGIN

		SELECT @i_seq_no = ISNULL(@i_seq_no,0)
		IF LEN(@i_seq_no) < 0
		BEGIN
			ROLLBACK TRANSACTION
			SELECT @o_Result = -3		-- 글정보오류
			RETURN 
		END	
	
		-- 수정
		IF @i_mode = 'edit'
		BEGIN
			SELECT @v_cnt = count(seq_no)
			FROM CM_RESTWORD WITH(NOLOCK)
			WHERE str_word = @i_str_word
				AND seq_no <> @i_seq_no
	
			If @v_cnt > 0 
			BEGIN
				ROLLBACK TRANSACTION
				SELECT @o_Result = -6	-- 이미 등록된 단어(수정시)
				RETURN
			END

			UPDATE CM_RESTWORD
			SET	str_word	= @i_str_word	,
				include_tag	= @i_include_tag
			WHERE seq_no = @i_seq_no
	
			IF @@ERROR<>0 or @@ROWCOUNT<>1
			BEGIN
				ROLLBACK TRANSACTION
				SELECT @o_Result = -4	-- 수정 오류
				RETURN
			END
	
			SELECT @o_seq_no = @i_seq_no
		END
	
		-- 삭제
		IF @i_mode = 'delete'
		BEGIN
			DELETE FROM CM_RESTWORD
			WHERE seq_no = @i_seq_no
	
			IF @@ERROR<>0 or @@ROWCOUNT<>1
			BEGIN
				ROLLBACK TRANSACTION
				SELECT @o_Result = -5	-- 삭제 오류
				RETURN
			END
		END
	END

	-- 성공
	COMMIT TRANSACTION
	SELECT @o_result = 0
	RETURN
END








GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.CM_RESTWORD_List_R    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/




/******************************************************************************
   이  름 : CM_RESTWORD_List_R
   설  명 : 금지단어 리스트
   반환값 : 	
   예  제 : 
   수정내역:
   Ver        	Date        	Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-14  	채성영         	1. 초기생성
 ******************************************************************************/
GO
CREATE PROCEDURE [CM_RESTWORD_List_R] 
	@i_SearchString     	varchar(50)	,
	@i_top		      	int		
AS
	
SET ROWCOUNT @i_top

BEGIN
	SELECT 	seq_no		,
		str_word	,
		ipt_time	,
		include_tag
	FROM CM_RESTWORD WITH(NOLOCK)
	WHERE str_word like '%' + @i_SearchString + '%'
	ORDER BY seq_no DESC
END









GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.CM_RESTWORD_View_R    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/





/******************************************************************************
   이  름 : CM_RESTWORD_View_R
   설  명 : 아이디 금지단어 내용보기
   반환값 : 	
   예  제 : 
   수정내역:
   Ver        	Date        	Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-14  	채성영         	1. 초기생성
 ******************************************************************************/
GO
CREATE PROCEDURE [CM_RESTWORD_View_R]
	@i_seq_no		int			,
	@o_str_word		varchar(30)	output	,	--단어
	@o_ipt_time		datetime	output	,	--등록일시
	@o_include_tag		char(1)		output		--포함문자 허용여부(Y/N)
AS
	
BEGIN
	SELECT	@o_str_word	= str_word	,
		@o_ipt_time	= ipt_time	,
		@o_include_tag	= include_tag
	FROM CM_RESTWORD WITH(NOLOCK)
	WHERE seq_no = @i_seq_no
END










GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GM_EQUIP_C    스크립트 날짜: 2015-11-15 오전 12:38:24 ******/
/*********************************************************************************************
   name 		:	(SP)SP_GM_EQUIP_C
   description 	:	inventory add item
   reference 	:	GM_EQUIP
   result 		:	-1 : UserNO가 잘못됨
					-3 : DB ERROR
					0 : OK
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2015-11-15  SWC CSPROJ       1. create
 *********************************************************************************************/
GO
CREATE  PROC [SP_GM_EQUIP_C] 
(
	@i_user_no			varchar(20)				,
	@i_slot_no			int						,
	@i_item_cd			int						,
	@o_sp_rtn			int				OUTPUT
) 
AS
DECLARE
	@v_row_cnt			int			,
	@v_upt_time			datetime	,
	@v_exp_time			datetime	,
	@v_money			bigint
BEGIN
	SET @o_sp_rtn 	= 0
	
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	SELECT 	@v_row_cnt = count(*)
	FROM 	GM_EQUIP
	WHERE 	user_no = @i_user_no 
		AND slot_no = @i_slot_no
	
	IF @v_row_cnt <> 0
	BEGIN
		UPDATE GM_EQUIP SET item_cd = @i_item_cd, upt_time = GETDATE() WHERE user_no = @i_user_no AND slot_no = @i_slot_no
	END
	else
	begin
		INSERT INTO GM_EQUIP VALUES (@i_user_no, @i_slot_no, @i_item_cd, GETDATE(), GETDATE())
	end
	
	IF @@ERROR <> 0 OR @@RowCount < 1
	BEGIN
		SET @o_sp_rtn = -3
		ROLLBACK TRAN
		RETURN 
	END
	
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GM_EQUIP_R    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/
/*********************************************************************************************
   name 		:	(SP)SP_GM_EQUIP_R
   description 	:	equipment read
   reference 	:	GM_EQUIP
   result 		:	@o_info 형식
				 	건수(count) + '||' + 슬롯번호(slot_no)1 + '||' + 아이템코드(item_cd)1 .... 
							    + '||' + 슬롯번호(slot_no)n + '||' + 아이템코드(item_cd)n
					@o_sp_rtn
					0 : 정상 
					-1 : 에러
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  CJH              1. create
   1.1        2005-02-14  CJH              return : recordset -> output parameter
 *********************************************************************************************/
GO
CREATE  PROC [SP_GM_EQUIP_R] 
(
	@i_user_no			varchar(20)				,
	@o_info				varchar(2000)	OUTPUT	,
	@o_sp_rtn			int				OUTPUT
) 
AS
DECLARE	
	@V_LINE		 	VARCHAR(2)	,
	@V_PIPE		 	VARCHAR(2)	,
	@v_data_cnt		int			,
	@v_slot_no		varchar(10)	,
	@v_item_cd		varchar(10)	
BEGIN
	SET @v_data_cnt	= 0
	SET @o_sp_rtn 	= -1
	SET @V_LINE		= '/'
	SET @V_PIPE		= '|'
	SET @o_info		= ''
	
	DECLARE cur CURSOR FORWARD_ONLY
	FOR
	SELECT	CAST(slot_no AS VARCHAR(8))		slot_no		,
			CAST(item_cd AS VARCHAR(8))		item_cd		
	FROM	GM_EQUIP WITH(NOLOCK)
	WHERE	user_no = @i_user_no
	ORDER BY slot_no ASC
	OPEN cur
	FETCH FROM cur INTO @v_slot_no, @v_item_cd
	WHILE @@FETCH_STATUS = 0
	BEGIN
		SELECT * FROM GM_INVEN WHERE user_no = @i_user_no AND slot_no = @v_slot_no AND item_cd = @v_item_cd AND exp_time > GETDATE()
		IF @@ROWCOUNT = 0
		BEGIN
			DELETE FROM GM_EQUIP WHERE user_no = @i_user_no AND slot_no = @v_slot_no AND item_cd = @v_item_cd
		END
		ELSE
		BEGIN
			SET @v_data_cnt = @v_data_cnt + 1
			SET @o_info		= @o_info + @v_slot_no + (@V_PIPE) + @v_item_cd + @V_LINE
		END
		FETCH FROM cur INTO @v_slot_no, @v_item_cd
	END
	SET @o_info = CAST(@v_data_cnt AS VARCHAR(8)) + @V_LINE + @o_info
	CLOSE cur
	DEALLOCATE cur
	
	SET @o_sp_rtn = 0
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GM_INVEN_C    스크립트 날짜: 2015-11-14 오후 07:11:39 ******/
/*********************************************************************************************
   name 		:	(SP)SP_GM_INVEN_C
   description 	:	inventory add item
   reference 	:	GM_INVEN, GM_RESULT
   result 		:	-1 : UserNO가 잘못됨
					-2 : 이미 무제한으로 가지고 있는 아이템
					-3 : DB ERROR
					0 : OK
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2015-11-14  SWC CSPROJ       1. create
 *********************************************************************************************/
GO
CREATE  PROC [SP_GM_INVEN_C] 
(
	@i_user_no			varchar(20)				,
	@i_slot_no			int						,
	@i_item_cd			int						,
	@i_period			int						,
	@i_price			int						,
	@o_sp_rtn			int				OUTPUT	,
	@o_sp_exp_year		int				OUTPUT	,
	@o_sp_exp_month		int				OUTPUT	,
	@o_sp_exp_date		int				OUTPUT	,
	@o_sp_exp_hour		int				OUTPUT
) 
AS
DECLARE
	@v_row_cnt			int			,
	@v_upt_time			datetime	,
	@v_exp_time			datetime	,
	@v_money			bigint
BEGIN
	SET @o_sp_rtn 	= 0
	
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	SELECT 	@v_row_cnt = count(*)
	FROM 	GM_INVEN
	WHERE 	user_no = @i_user_no 
		AND slot_no = @i_slot_no
		AND item_cd = @i_item_cd
	
	IF @v_row_cnt <> 0
	BEGIN
		SELECT @v_exp_time = exp_time FROM GM_INVEN WHERE user_no = @i_user_no AND slot_no = @i_slot_no AND item_cd = @i_item_cd
		
		IF NULLIF(@v_exp_time, '') IS NULL
		BEGIN
			SET @o_sp_rtn = -2
			RETURN
		END
		
		SELECT @v_exp_time = DATEADD(day, @i_period, @v_exp_time)
	END
	else
	begin
		SELECT @v_exp_time = DATEADD(day, @i_period, GETDATE())
	end
	
	SELECT @v_upt_time = GETDATE()
		
	IF @v_row_cnt <> 0
	BEGIN
		UPDATE GM_INVEN SET upt_time = @v_upt_time, exp_time = @v_exp_time WHERE user_no = @i_user_no AND slot_no = @i_slot_no AND item_cd = @i_item_cd
	END
	ELSE
	BEGIN
		INSERT INTO GM_INVEN VALUES (@i_user_no, @i_slot_no, @i_item_cd, GETDATE(), @v_upt_time, @v_exp_time)
	END
	
	IF @@ERROR <> 0 OR @@RowCount < 1
	BEGIN
		SET @o_sp_rtn = -3
		ROLLBACK TRAN
		RETURN 
	END
	
	SELECT @v_money = user_money FROM GM_RESULT WHERE user_no = @i_user_no
	
	IF @@ERROR <> 0 OR @@RowCount < 1
	BEGIN
		SET @o_sp_rtn = -3
		ROLLBACK TRAN
		RETURN 
	END
	
	SET @v_money = @v_money - @i_price
	
	UPDATE GM_RESULT SET user_money = @v_money, upt_time = @v_upt_time WHERE user_no = @i_user_no
	
	IF @@ERROR <> 0 OR @@RowCount < 1
	BEGIN
		SET @o_sp_rtn = -3
		ROLLBACK TRAN
		RETURN 
	END
	
	SELECT @o_sp_exp_year = DATEPART(year, @v_exp_time)
	SELECT @o_sp_exp_month = DATEPART(month, @v_exp_time)
	SELECT @o_sp_exp_date = DATEPART(day, @v_exp_time)
	SELECT @o_sp_exp_hour = DATEPART(hour, @v_exp_time)
	
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GM_INVEN_R    스크립트 날짜: 2005-10-15 오후 10:34:39 ******/
/*********************************************************************************************
   name 		:	(SP)SP_GM_INVEN_R
   description 	:	inventory read
   reference 	:	GM_INVEN
   result 		:	건수(count) + '||' + 슬롯번호(slot_no)1 + '||' + 아이템코드(item_cd)1 .... 
							    + '||' + 슬롯번호(slot_no)n + '||' + 아이템코드(item_cd)n
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  CJH              1. create
   1.1        2005-02-14  CJH              return : recordset -> output parameter
 *********************************************************************************************/
GO
CREATE  PROC [SP_GM_INVEN_R] 
(
	@i_user_no			varchar(20)				,
	@o_info				varchar(2000)	OUTPUT	,
	@o_sp_rtn			int				OUTPUT
) 
AS
DECLARE	
	@V_LINE		 	VARCHAR(2)	,
	@V_PIPE		 	VARCHAR(2)	,
	@v_data_cnt		int			,
	@v_slot_no		varchar(10)	,
	@v_item_cd		varchar(10)	,
	@v_exp_year		varchar(10)	,
	@v_exp_month	varchar(10)	,
	@v_exp_date		varchar(10)	,
	@v_exp_hour		varchar(10)	,
	@v_exp_time		DATETIME			
BEGIN
	SET @v_data_cnt	= 0
	SET @o_sp_rtn 	= 0
	SET @v_LINE		= '/'
	SET @v_PIPE		= '|'
	SET @o_info		= ''
	
	DECLARE cur CURSOR FORWARD_ONLY
	FOR
	SELECT	CAST(slot_no AS VARCHAR(8))		slot_no		,
			CAST(item_cd AS VARCHAR(8))		item_cd		,
			CAST(DATEPART(year, exp_time) AS VARCHAR(8)) exp_time_year,
			CAST(DATEPART(month, exp_time) AS VARCHAR(8)) exp_time_month,
			CAST(DATEPART(day, exp_time) AS VARCHAR(8)) exp_time_date,
			CAST(DATEPART(hour, exp_time) AS VARCHAR(8)) exp_time_hour,
			exp_time
	FROM	GM_INVEN WITH(NOLOCK)
	WHERE	user_no = @i_user_no
	ORDER BY slot_no ASC
	OPEN cur
	FETCH FROM cur INTO @v_slot_no, @v_item_cd, @v_exp_year, @v_exp_month, @v_exp_date, @v_exp_hour, @v_exp_time
	WHILE @@FETCH_STATUS = 0
	BEGIN
		IF @v_exp_time < GETDATE()
		BEGIN
			DELETE FROM GM_INVEN WHERE user_no = @i_user_no AND item_cd = @v_item_cd AND slot_no = @v_slot_no
		END
		ELSE
		BEGIN
			SET @v_data_cnt = @v_data_cnt + 1
			SET @o_info = @o_info + @v_slot_no + (@V_PIPE) + @v_item_cd + (@V_PIPE) + @v_exp_year + (@V_PIPE) + @v_exp_month + (@V_PIPE) + @v_exp_date + (@V_PIPE) + @v_exp_hour + @V_LINE
		END
		FETCH FROM cur INTO @v_slot_no, @v_item_cd, @v_exp_year, @v_exp_month, @v_exp_date, @v_exp_hour, @v_exp_time
	END
	SET @o_info = CAST(@v_data_cnt AS VARCHAR(8)) + @V_LINE + @o_info
	CLOSE cur
	DEALLOCATE cur
	
	SET @o_sp_rtn = 0
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GM_RESULT_C    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/


/******************************************************************************
   name 		:	(SP)SP_GM_RESULT_C
   description 	:	GM_RESULT create
   reference 	:	GM_RESULT 
   result 		:	@sp_rtn
					-1 : insert sql error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  CJH              1. create
   1.0        2005-07-04  박정식           1. max_kill_cnt, max_ㅗ_kill_cnt, user_rank 추가
 ******************************************************************************/
GO
CREATE   PROC [SP_GM_RESULT_C]
(
	@i_user_no			varchar(20)	,
	@o_user_exp			bigint		,
	@o_user_money		bigint		,
	@o_kill_cnt			int			,
	@o_death_cnt		int			,
	@o_h_kill_cnt		int			,
	@o_h_death_cnt		int			,
	@o_win_cnt			int			,
	@o_lose_cnt			int			,
	@o_draw_cnt			int			,
	@o_sp_rtn			int			OUTPUT
) 
AS
DECLARE 
	@v_ipt_time			datetime
BEGIN
	SET @v_ipt_time		= GetDate()
	SET @o_user_exp		= IsNull(@o_user_exp	, 0) 
	SET @o_user_money	= IsNull(@o_user_money	, 0) 
	SET @o_kill_cnt		= IsNull(@o_kill_cnt	, 0) 
	SET @o_death_cnt	= IsNull(@o_death_cnt	, 0) 
	SET @o_h_kill_cnt	= IsNull(@o_h_kill_cnt	, 0) 
	SET @o_h_death_cnt	= IsNull(@o_h_death_cnt	, 0) 
	SET @o_win_cnt		= IsNull(@o_win_cnt		, 0) 
	SET @o_lose_cnt		= IsNull(@o_lose_cnt	, 0) 
	SET @o_draw_cnt		= IsNull(@o_draw_cnt	, 0)
	BEGIN TRAN
	INSERT INTO GM_RESULT(
				user_no			,
				user_exp		,
				user_money		,
				kill_cnt		,
				death_cnt		,
				h_kill_cnt		,
				h_death_cnt		,
				win_cnt			,
				lose_cnt		,
				draw_cnt		,
				max_kill_cnt	,
				max_h_kill_cnt	,
				user_rank		,
				ipt_time		,
				upt_time		)
		VALUES(	@i_user_no		,	
				@o_user_exp		,
				@o_user_money	,	
				@o_kill_cnt		,	
				@o_death_cnt	,	
				@o_h_kill_cnt	,	
				@o_h_death_cnt	,	
				@o_win_cnt		,	
				@o_lose_cnt		,	
				@o_draw_cnt		,
				0				,
				0				,
				dbo.FN_GetUserCount()	,
				@v_ipt_time		,
				@v_ipt_time		)
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -1
		RETURN
	END
	COMMIT TRAN
	RETURN
END




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GM_RESULT_D    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name 		:	(SP)SP_GM_RESULT_d
   description 	:	GM_RESULT delete
   reference 	:	GM_RESULT 
   result 		:	@sp_rtn
					-1 : d sql error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-04-20  CJH              1. create
 ******************************************************************************/
GO
CREATE PROC [SP_GM_RESULT_D]
(
	@i_user_no			varchar(20)	,
	@o_sp_rtn			int			OUTPUT
) 
AS
DECLARE 
	@v_user_exp			bigint		,
	@v_user_money		bigint		,
	@v_kill_cnt			int			,
	@v_death_cnt		int			,
	@v_h_kill_cnt		int			,
	@v_h_death_cnt		int			,
	@v_win_cnt			int			,
	@v_lose_cnt			int			,
	@v_draw_cnt			int			,
	@v_upt_time			datetime	,
	@v_rowcnt			int			,
	@v_in_sp_rtn		int
BEGIN
	SELECT	@v_user_exp		= user_exp		,
			@v_user_money	= user_money	,
			@v_kill_cnt		= kill_cnt		,
			@v_death_cnt	= death_cnt		,
			@v_h_kill_cnt	= h_kill_cnt	,
			@v_h_death_cnt	= h_death_cnt	,
			@v_win_cnt		= win_cnt		,
			@v_lose_cnt		= lose_cnt		,
			@v_draw_cnt		= draw_cnt		
	FROM 	GM_RESULT
	WHERE	user_no = @i_user_no
	SET	@v_rowcnt =@@ROWCOUNT
	SET @v_upt_time		= GetDate()
	SET @v_user_exp		= IsNull(@v_user_exp	, 0) 
	SET @v_user_money	= IsNull(@v_user_money	, 0) 
	SET @v_kill_cnt		= IsNull(@v_kill_cnt	, 0) 
	SET @v_death_cnt	= IsNull(@v_death_cnt	, 0) 
	SET @v_h_kill_cnt	= IsNull(@v_h_kill_cnt	, 0) 
	SET @v_h_death_cnt	= IsNull(@v_h_death_cnt	, 0) 
	SET @v_win_cnt		= IsNull(@v_win_cnt		, 0) 
	SET @v_lose_cnt		= IsNull(@v_lose_cnt	, 0) 
	SET @v_draw_cnt		= IsNull(@v_draw_cnt	, 0)
	IF @v_rowcnt > 0 OR @@Error <> 0
	BEGIN
		BEGIN TRAN
		--삭제될 전적 로그 작성.
		EXEC SALOGDB.dbo.SP_GM_RESULT_LOG_C  @i_user_no		,
								 @v_user_exp	,
								 @v_user_money	,
								 @v_kill_cnt	,
								 @v_death_cnt	,
								 @v_h_kill_cnt	,
								 @v_h_death_cnt	,
								 @v_win_cnt		,
								 @v_lose_cnt	,
								 @v_draw_cnt	,
								 @v_upt_time	,
								 @v_in_sp_rtn OUTPUT 
		IF @@Error <> 0 OR @v_in_sp_rtn <> 0 
		BEGIN
			IF @@TRANCOUNT > 0  ROLLBACK TRAN
			SET @o_sp_rtn = -1
			RETURN
		END
		--전적삭제.	
		DELETE 	FROM GM_RESULT
		WHERE	user_no = @i_user_no
		IF  @@Error <> 0
		BEGIN
			IF @@TRANCOUNT > 0  ROLLBACK TRAN
			SET @o_sp_rtn = -1
			RETURN			
		END
		COMMIT TRAN
	END
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GM_RESULT_R    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/


/******************************************************************************
   name 		:	(SP)SP_GM_RESULT_R
   description 	:	GM_RESULT read
   reference 	:	GM_RESULT, SP_GM_RESULT_C
   result 		:	@sp_rtn
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  CJH              1. create
 ******************************************************************************/
GO
CREATE    PROC [SP_GM_RESULT_R] 
(
	@i_user_no			varchar(20)			,
	@o_user_exp			bigint		OUTPUT	, 
	@o_user_money		bigint		OUTPUT	,	 
	@o_kill_cnt			int			OUTPUT	,
	@o_death_cnt		int			OUTPUT	, 
	@o_h_kill_cnt		int			OUTPUT	, 
	@o_h_death_cnt		int			OUTPUT	, 
	@o_win_cnt			int			OUTPUT	, 
	@o_lose_cnt			int			OUTPUT	, 
	@o_draw_cnt			int			OUTPUT	, 
	@o_sp_rtn			int			OUTPUT
) 
AS
DECLARE 
	@v_rowcnt			int,
	@v_in_sp_rtn		int
BEGIN
	SET @o_sp_rtn = -1
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	SELECT 	@o_user_exp		= user_exp		, 
			@o_user_money	= user_money	, 
			@o_kill_cnt		= kill_cnt		, 
			@o_death_cnt	= death_cnt	    , 
			@o_h_kill_cnt	= h_kill_cnt	, 
			@o_h_death_cnt	= h_death_cnt	, 
			@o_win_cnt		= win_cnt		, 
			@o_lose_cnt		= lose_cnt		, 
			@o_draw_cnt		= draw_cnt		
	FROM	GM_RESULT
	WHERE	user_no = @i_user_no
	SET @v_rowcnt = @@ROWCOUNT
	SET @o_user_exp		= IsNull(@o_user_exp	, 4000) 
	SET @o_user_money	= IsNull(@o_user_money	, 0) 
	SET @o_kill_cnt		= IsNull(@o_kill_cnt	, 0) 
	SET @o_death_cnt	= IsNull(@o_death_cnt	, 0) 
	SET @o_h_kill_cnt	= IsNull(@o_h_kill_cnt	, 0) 
	SET @o_h_death_cnt	= IsNull(@o_h_death_cnt	, 0) 
	SET @o_win_cnt		= IsNull(@o_win_cnt		, 0) 
	SET @o_lose_cnt		= IsNull(@o_lose_cnt	, 0) 
	SET @o_draw_cnt		= IsNull(@o_draw_cnt	, 0)
	IF @v_rowcnt < 1 
	BEGIN
		EXEC SP_GM_RESULT_C @i_user_no	,
							4000		,	--@i_user_exp,
							0			,	--@i_user_money,
							0			,	--@i_kill_cnt,
							0			,	--@i_death_cnt,
							0			,	--@i_h_kill_cnt,
							0			,	--@i_h_death_cnt,
							0			,	--@i_win_cnt,
							0			,	--@i_lose_cnt,
							0			,	--@i_draw_cnt,
							@v_in_sp_rtn OUTPUT 
		IF @v_in_sp_rtn <> 0 
		BEGIN
			SET @o_sp_rtn = -2
			RETURN 
		END
	END
	SET @o_sp_rtn = 0
	RETURN 
END




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GS_GM_CHARACTER_U    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name   		: (SP)SP_GS_GM_CHARACTER_U
   description  : (game-server) save character info (캐릭터 저장)
   reference  	: GM_RESULT, SP_GM_RESULT_C
   result   	: @sp_rtn
				-1 : argument error.
				-2 : update sql error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-03-31  CJH              1. create
 ******************************************************************************/
GO
CREATE    PROC [SP_GS_GM_CHARACTER_U]
(
	@i_user_no			varchar(20) ,	-- 회원번호
	@i_a_model_id		int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_a_headskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_a_bodyskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_b_model_id		int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_b_headskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_b_bodyskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@o_sp_rtn			int   OUTPUT
) 
AS
DECLARE 
	@v_row_cnt			int			,
	@v_upt_time			datetime	,
	@v_in_sp_rtn		int 
BEGIN
	SET @o_sp_rtn = -21
	
	--argument validate
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -21
		RETURN
	END
	
	SELECT @v_upt_time = GetDate()
	
	SELECT 	@v_row_cnt = count(*)
	FROM 	GM_CHARACTER
	WHERE 	user_no = @i_user_no 
	
	BEGIN TRAN
	IF @v_row_cnt > 0 
	BEGIN
		--Execute UPDATE-SQL
		UPDATE  GM_CHARACTER SET 
				a_model_id 		= CASE @i_a_model_id 	WHEN -1 THEN a_model_id 	ELSE @i_a_model_id		END ,
				a_headskin_id	= CASE @i_a_headskin_id WHEN -1 THEN a_headskin_id 	ELSE @i_a_headskin_id	END ,
				a_bodyskin_id	= CASE @i_a_bodyskin_id WHEN -1 THEN a_bodyskin_id 	ELSE @i_a_bodyskin_id	END ,
				b_model_id 		= CASE @i_b_model_id 	WHEN -1 THEN b_model_id 	ELSE @i_b_model_id		END ,
				b_headskin_id	= CASE @i_b_headskin_id	WHEN -1 THEN b_model_id 	ELSE @i_b_headskin_id	END ,
				b_bodyskin_id	= CASE @i_b_bodyskin_id	WHEN -1 THEN b_model_id 	ELSE @i_b_bodyskin_id	END ,
				upt_time		= @v_upt_time
		WHERE 	user_no  = @i_user_no
		IF @@ERROR <> 0 OR @@RowCount < 1
		BEGIN
			SET @o_sp_rtn = -22
			ROLLBACK TRAN
			RETURN 
		END
	END
	ELSE
	BEGIN
		--Execute INSERT-SQL
		INSERT INTO	GM_CHARACTER
			(
				user_no			,
				a_model_id 		,
				a_headskin_id	,
				a_bodyskin_id	,
				b_model_id 		,
				b_headskin_id	,
				b_bodyskin_id	,
				ipt_time		,
				upt_time
			)
		VALUES	
			(
				@i_user_no		,
				@i_a_model_id	,
				@i_a_headskin_id,
				@i_a_bodyskin_id,
				@i_b_model_id	,
				@i_b_headskin_id,
				@i_b_bodyskin_id,
				getdate()		,
				getdate()
			)			
		IF @@ERROR <> 0 OR @@RowCount < 1
		BEGIN
			SET @o_sp_rtn = -23
			ROLLBACK TRAN
			RETURN 
		END
	END
	
	SET @o_sp_rtn = 0
	COMMIT TRAN
	
	RETURN 
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GS_GM_INVEN_EQUIP_R    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/*********************************************************************************************
   name 		:	(SP)SP_GS_GM_INVEN_EQUIP_R
   description 	:	Game-Server read inventory & equipment
   reference 	:	SP_GM_INVEN_R, SP_GM_EQUIP_R
   result 		:	@o_inven_info, @o_equip_info 형식
					 	count + '||' + slot_no_1 + '||' + item_cd_1 .... 
					    + '||' + slot_no_n + '||' + item_cd_n
						@o_inven_info = '0', @o_equip_info = '0' >>> no data
					@o_sp_rtn
						0 : success.
						-1: argument error.
						-2: read inventory infomation error.
						-3: read equipment infomation error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-14  CJH              1. create
 *********************************************************************************************/
GO
CREATE  PROC [SP_GS_GM_INVEN_EQUIP_R] 
(
	@i_user_no			varchar(20)				,
	@o_inven_info		varchar(2000)	OUTPUT	,
	@o_equip_info		varchar(2000)	OUTPUT	,
	@o_sp_rtn			int				OUTPUT
) 
AS
DECLARE	
	@i_in_sp_rtn 		int
BEGIN
	/********************************************
	 * 1. Vaildate argument 
	 ********************************************/
	SET @i_user_no = IsNull(@i_user_no, '')
	IF Len(@i_user_no) < 1 
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	/********************************************
	 * 2. read inventory infomation.
	 ********************************************/
	EXEC SP_GM_INVEN_R @i_user_no, @o_inven_info OUTPUT, @i_in_sp_rtn OUTPUT 
	IF 	@i_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -2
		RETURN
	END
	/********************************************
	 * 3. Read equipment infomation.
	 ********************************************/
	EXEC SP_GM_EQUIP_R @i_user_no, @o_equip_info OUTPUT, @i_in_sp_rtn OUTPUT 
	IF 	@i_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -3
		RETURN
	END
	SET @o_sp_rtn = 0
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_GS_GM_LEVEL_R    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/

/******************************************************************************
   name 		:	(SP)SP_GS_GM_LEVEL_R
   description 	:	계급테이블 리천
   reference 	:	GM_LEVEL
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> 초기화 오류
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-06-15  박정식			1. create
 ******************************************************************************/
GO
CREATE      PROCEDURE [SP_GS_GM_LEVEL_R]
	@o_result		NVARCHAR(2000)	OUT ,
	@o_sp_rtn		INT	OUT
AS
	DECLARE @v_delimeter	CHAR(1)
	DECLARE @v_seq_no		INT
	DECLARE @v_level_name 	NVARCHAR(20)
	DECLARE @v_from_exp		INT
	DECLARE @v_to_exp		INT
	DECLARE @v_top_ratio	NUMERIC(8, 3)
BEGIN
	SELECT @o_result = ''
	SELECT @o_sp_rtn = -1
	SELECT @v_delimeter = '|'
	DECLARE cursor_Level CURSOR LOCAL FAST_FORWARD FOR 
		SELECT 	seq_no, level_name, from_exp, to_exp, top_ratio
		FROM 	GM_LEVEL
		ORDER BY seq_no
	OPEN cursor_Level
	FETCH NEXT FROM cursor_Level INTO 	@v_seq_no,
										@v_level_name, 
										@v_from_exp, 
										@v_to_exp, 
										@v_top_ratio
	WHILE @@FETCH_STATUS = 0 BEGIN
		SELECT	@o_result =	@o_result + 
							CAST(@v_seq_no AS VARCHAR) + @v_delimeter + 
							@v_level_name + @v_delimeter + 
							CAST(@v_from_exp AS VARCHAR) + @v_delimeter + 
							CAST(@v_to_exp AS VARCHAR) + @v_delimeter + 
							CAST(@v_top_ratio AS VARCHAR) + CHAR(13)
		FETCH NEXT FROM cursor_Level INTO 	@v_seq_no,
											@v_level_name, 
											@v_from_exp, 
											@v_to_exp, 
											@v_top_ratio
	END
	SELECT @o_sp_rtn = 0
	--print @o_result
END



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF



/******  dbo.SP_GS_GM_RANK_R    2007.07.10 9:30 ******/

/******************************************************************************
   name 		:	(SP)SP_GS_GM_RANK_R
   description 	:	所有称号
   reference 	:	GM_RANK
   result 		:	@o_sp_rtn
					0  -> 成功
					-1 -> 没有记录
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2007-07-10  bean				1. create
 ******************************************************************************/

GO
CREATE       PROCEDURE [SP_GS_GM_RANK_R]
	@o_result		NVARCHAR(256)	OUT ,
	@o_sp_rtn		INT	OUT
AS
	DECLARE @v_delimeter	CHAR(1)
	DECLARE @v_seq_no		INT
	DECLARE @v_rank_name 	NVARCHAR(20)
	DECLARE @v_min_exp		INT
BEGIN
	SELECT @o_result = ''
	SELECT @o_sp_rtn = -1
	SELECT @v_delimeter = '|'
	DECLARE cursor_Rank CURSOR LOCAL FAST_FORWARD FOR 
		SELECT 	seq_no, rank_name, min_exp
		FROM 	GM_RANK
		ORDER BY seq_no
	OPEN cursor_Rank
	FETCH NEXT FROM cursor_Rank INTO 	@v_seq_no,
										@v_rank_name, 
										@v_min_exp
	WHILE @@FETCH_STATUS = 0 BEGIN
		SELECT	@o_result =	@o_result + 
							CAST(@v_seq_no AS VARCHAR) + @v_delimeter + 
							@v_rank_name + @v_delimeter + 
							CAST(@v_min_exp AS VARCHAR) + CHAR(13)
		FETCH NEXT FROM cursor_Rank INTO 	@v_seq_no,
											@v_rank_name, 
											@v_min_exp

	END
	SELECT @o_sp_rtn = 0
	--print @o_result
END







GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF


/****** 개체: 저장 프로시저 dbo.SP_GS_GM_RESULT_R    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/


/******************************************************************************
   name 		:	(SP)SP_GS_GM_RESULT_R
   description 	:	GM_RESULT read
   reference 	:	GM_RESULT, SP_GM_RESULT_C
   result 		:	@sp_rtn
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-03-22  CJH              1. create
   1.0        2005-06-15  박정식           1. o_level_no, o_level_name 추가
   1.0        2005-07-04  박정식           1. o_max_kill_cnt, o_max_h_kill_cnt, o_user_rank 추가
 ******************************************************************************/
GO
CREATE          PROC [SP_GS_GM_RESULT_R] 
(
	@i_user_no			varchar(20)			,
	@o_level_no			INT				OUTPUT		,
	@o_level_name		NVARCHAR(20)	OUTPUT		,
	@o_user_exp			bigint			OUTPUT	, 
	@o_user_money		bigint			OUTPUT	,	 
	@o_kill_cnt			int				OUTPUT	,
	@o_death_cnt		int				OUTPUT	, 
	@o_h_kill_cnt		int				OUTPUT	, 
	@o_h_death_cnt		int				OUTPUT	, 
	@o_win_cnt			int				OUTPUT	, 
	@o_lose_cnt			int				OUTPUT	, 
	@o_draw_cnt			int				OUTPUT	, 
	@o_max_kill_cnt		INT				OUTPUT	,
	@o_max_h_kill_cnt	INT				OUTPUT	,
	@o_user_rank		INT				OUTPUT	,
	@o_sp_rtn			int				OUTPUT
) 
AS
DECLARE 

	@v_rowcnt			int,
	@v_in_sp_rtn		int

BEGIN

	SET @o_sp_rtn = -1

	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END

	SELECT 	@o_user_exp			= user_exp			, 
			@o_user_money		= user_money		, 
			@o_kill_cnt			= kill_cnt			, 
			@o_death_cnt		= death_cnt	    	, 
			@o_h_kill_cnt		= h_kill_cnt		, 
			@o_h_death_cnt		= h_death_cnt		, 
			@o_win_cnt			= win_cnt			, 
			@o_lose_cnt			= lose_cnt			, 
			@o_draw_cnt			= draw_cnt			,
			@o_level_no 		= level_no			,
			@o_level_name 		= level_name		,
			@o_max_kill_cnt 	= max_kill_cnt		,
			@o_max_h_kill_cnt	= max_h_kill_cnt	,
			@o_user_rank		= user_rank
	FROM	GM_RESULT
	WHERE	user_no = @i_user_no

	SET @v_rowcnt = @@ROWCOUNT

	SELECT 	@o_user_exp			= ISNULL(@o_user_exp, 0)		, 
			@o_user_money		= ISNULL(@o_user_money, 0)		, 
			@o_kill_cnt			= ISNULL(@o_kill_cnt, 0)		, 
			@o_death_cnt		= ISNULL(@o_death_cnt, 0)	    , 
			@o_h_kill_cnt		= ISNULL(@o_h_kill_cnt, 0)		, 
			@o_h_death_cnt		= ISNULL(@o_h_death_cnt, 0)		, 
			@o_win_cnt			= ISNULL(@o_win_cnt, 0)			, 
			@o_lose_cnt			= ISNULL(@o_lose_cnt, 0)		, 
			@o_draw_cnt			= ISNULL(@o_draw_cnt, 0)		,
			@o_level_no 		= ISNULL(@o_level_no, 0)		,
			@o_level_name 		= ISNULL(@o_level_name, '에러')	,
			@o_max_kill_cnt 	= ISNULL(@o_max_kill_cnt, 0)	,
			@o_max_h_kill_cnt	= ISNULL(@o_max_h_kill_cnt, 0)	,
			@o_user_rank		= ISNULL(@o_user_rank, dbo.FN_GetUserCount())	
	IF @v_rowcnt < 1 
	BEGIN
		EXEC SP_GM_RESULT_C @i_user_no	,
							0			,	--@i_user_exp,
							30000		,	--@i_user_money, (초기자금)
							0			,	--@i_kill_cnt,
							0			,	--@i_death_cnt,
							0			,	--@i_h_kill_cnt,
							0			,	--@i_h_death_cnt,
							0			,	--@i_win_cnt,
							0			,	--@i_lose_cnt,
							0			,	--@i_draw_cnt,
							@v_in_sp_rtn OUTPUT 
		IF @v_in_sp_rtn <> 0 
		BEGIN
			SET @o_sp_rtn = -2
			RETURN 
		END
		
		SET @o_user_money = 30000
	END
	SET @o_sp_rtn = 0
	RETURN 
END




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_GS_GM_RESULT_U    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/






/******************************************************************************
   name 		:	(SP)SP_GS_GM_RESULT_U
   description 	:	(game-server) save game result(게임전적저장)
   reference 	:	GM_RESULT, SP_GM_RESULT_C
   result 		:	@sp_rtn
					-1 : argument error.
					-2 : update sql error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  CJH              1. create
   1.1        2005-04-19  CJH              1. 음수발생하지 않도록 수정.
   1.5		  2005-05-23  litra			   Linked Server 관련해서 수정
   1.7		  2005-06-15  litra			   결과 적용된 아웃풋 변수 추가
   1.3        2005-06-30  박정식           1. @i_equipment, @i_new_user_flag, @i_reason_sort 추가
   1.4        2005-07-04  박정식           1. @i_after_max_kill_cnt, @i_after_max_h_kill_cnt, @i_after_user_rank 추가
 ******************************************************************************/
GO
CREATE            PROC [SP_GS_GM_RESULT_U]
(
	@i_user_no			varchar(20)	,
	@i_user_exp			bigint		,
	@i_user_money		bigint		,
	@i_kill_cnt			int			,
	@i_death_cnt		int			,
	@i_h_kill_cnt		int			,
	@i_h_death_cnt		int			,
	@i_win_cnt			int			,
	@i_lose_cnt			int			,
	@i_draw_cnt			int			,
	@i_ServerID			CHAR(4)	= NULL	,
	@i_room_no			INT		= NULL	,
	@i_equipment1		INT				,
	@i_equipment2		INT				,
	@i_equipment3		INT				,
	@i_equipment4		INT				,
	@i_equipment5		INT				,
	@i_equipment6		INT				,
	@i_new_user_flag	CHAR(1)			,
	@i_reason_sort		CHAR(1)			,
	@o_level_no			INT				OUT	,
	@o_level_name		NVARCHAR(20)	OUT	,
	@o_user_exp			bigint			OUT	,
	@o_user_money		bigint			OUT	,
	@o_kill_cnt			int				OUT	,
	@o_death_cnt		int				OUT	,
	@o_h_kill_cnt		int				OUT	,
	@o_h_death_cnt		int				OUT	,
	@o_win_cnt			int				OUT	,
	@o_lose_cnt			int				OUT	,
	@o_draw_cnt			int				OUT	,
	@o_max_kill_cnt		INT				OUT	,
	@o_max_h_kill_cnt	INT				OUT	,
	@o_user_rank		INT				OUT	,
	@o_sp_rtn			int	  OUTPUT
) 
AS
DECLARE 
	@v_upt_time			datetime	,
	@v_in_sp_rtn		int			,
	@v_level_no			int			,
	@v_user_exp			int			,
	@v_level_name		NVARCHAR(20),
	@v_user_type		int
BEGIN
	SET @o_sp_rtn = -1
	--argument validate
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	--NULL validate
	SET @i_user_exp		= IsNull(@i_user_exp	, 0) 
	SET @i_user_money	= IsNull(@i_user_money	, 0) 
	SET @i_kill_cnt		= IsNull(@i_kill_cnt	, 0) 
	SET @i_death_cnt	= IsNull(@i_death_cnt	, 0) 
	SET @i_h_kill_cnt	= IsNull(@i_h_kill_cnt	, 0) 
	SET @i_h_death_cnt	= IsNull(@i_h_death_cnt	, 0) 
	SET @i_win_cnt		= IsNull(@i_win_cnt		, 0) 
	SET @i_lose_cnt		= IsNull(@i_lose_cnt	, 0) 
	SET @i_draw_cnt		= IsNull(@i_draw_cnt	, 0)
	SET	@v_upt_time		= GetDate()
	
	SELECT @v_user_exp = user_exp FROM GM_RESULT WHERE user_no = @i_user_no
	
	SET @v_user_exp		= CASE SIGN(@v_user_exp + @i_user_exp)
						  	WHEN -1 THEN 0 
							ELSE (@v_user_exp + @i_user_exp)
						  END 
	IF @@ERROR <> 0 OR @@ROWCOUNT < 1
	BEGIN
		SET @o_sp_rtn = -2
		RETURN
	END
	
	--get new level from table
	SELECT @v_level_no = seq_no, @v_level_name = level_name FROM GM_LEVEL WHERE @v_user_exp BETWEEN from_exp AND to_exp
	IF @@ERROR <> 0 OR @@ROWCOUNT < 1
	BEGIN
		SET @v_level_no = 0
	END
	
	SELECT @v_user_type = user_type FROM MB_USR WHERE user_no = @i_user_no
	IF @@ERROR <> 0 OR @@ROWCOUNT < 1
	BEGIN
		SET @o_sp_rtn = -2
		RETURN
	END
	
	if @v_user_type = 1
	BEGIN
		SET @v_level_no = 67
		SET @v_level_name = N'대원수'
	END
	
	
	SET @o_level_no = @v_level_no
	SET @o_level_name = @v_level_name
	
	
	BEGIN TRAN
	--Execute UPDATE-SQL
	UPDATE 	GM_RESULT SET	
			user_exp	= CASE SIGN(user_exp + @i_user_exp)
						  	WHEN -1 THEN 0 
							ELSE (user_exp + @i_user_exp)
						  END 		, 
			user_money	= CASE SIGN(user_money + @i_user_money)
							WHEN -1 THEN 0		--계산결과가 음수면 0으로 설정한다.
							ELSE (user_money + @i_user_money)
						  END 		, 
			kill_cnt	= CASE SIGN(kill_cnt + @i_kill_cnt)
						  	WHEN -1 THEN 0 
							ELSE (kill_cnt + @i_kill_cnt)
						  END 		, 
			death_cnt	= CASE SIGN( death_cnt + @i_death_cnt )
						  	WHEN -1 THEN 0 
							ELSE ( death_cnt + @i_death_cnt )
						  END 		,  
			h_kill_cnt	= CASE SIGN( h_kill_cnt	+ @i_h_kill_cnt )
						  	WHEN -1 THEN 0 
							ELSE ( h_kill_cnt + @i_h_kill_cnt )
						  END 		,  
			h_death_cnt	= CASE SIGN( h_death_cnt + @i_h_death_cnt )
						  	WHEN -1 THEN 0 
							ELSE ( h_death_cnt + @i_h_death_cnt )
						  END 		,  
			win_cnt		= CASE SIGN( win_cnt + @i_win_cnt )
						  	WHEN -1 THEN 0 
							ELSE ( win_cnt + @i_win_cnt )
						  END		, 
			lose_cnt	= CASE SIGN( lose_cnt + @i_lose_cnt )
						  	WHEN -1 THEN 0 
							ELSE ( lose_cnt	+ @i_lose_cnt )
						  END		, 
			draw_cnt	= CASE SIGN( draw_cnt + @i_draw_cnt	 )
						  	WHEN -1 THEN 0 
							ELSE ( draw_cnt	+ @i_draw_cnt )
						  END		,
			max_kill_cnt = CASE SIGN( max_kill_cnt - @i_kill_cnt	 )
						  	WHEN -1 THEN @i_kill_cnt 
							ELSE ( max_kill_cnt )
						  END		,
			max_h_kill_cnt = CASE SIGN( max_h_kill_cnt - @i_h_kill_cnt	 )
						  	WHEN -1 THEN @i_h_kill_cnt 
							ELSE ( max_h_kill_cnt )
						  END		,
			level_no = @v_level_no,
			level_name = @v_level_name,
			upt_time	= @v_upt_time
	WHERE	user_no		= @i_user_no
	IF @@ERROR <> 0 
	BEGIN
		SET @o_sp_rtn = -2
		ROLLBACK TRAN
		RETURN 
	END
	EXEC SP_GS_GM_RESULT_R 	@i_user_no, 
							@o_level_no 	OUTPUT	,
							@o_level_name	OUTPUT	,
							@o_user_exp		OUTPUT	, 
							@o_user_money	OUTPUT	,	 
							@o_kill_cnt		OUTPUT	,
							@o_death_cnt	OUTPUT	, 
							@o_h_kill_cnt	OUTPUT	, 
							@o_h_death_cnt	OUTPUT	, 
							@o_win_cnt		OUTPUT	, 
							@o_lose_cnt		OUTPUT	, 
							@o_draw_cnt		OUTPUT	, 
							@o_max_kill_cnt		OUTPUT	,
							@o_max_h_kill_cnt	OUTPUT	,
							@o_user_rank		OUTPUT	,
							@v_in_sp_rtn 	OUTPUT 
	IF @@ERROR <> 0 OR @v_in_sp_rtn <> 0
	BEGIN
		SET @o_sp_rtn = -3
		ROLLBACK TRAN
		RETURN 
	END
	SET @o_sp_rtn = 0
	COMMIT TRAN
	--Create LOG 
	EXEC SALOGDB.dbo.SP_GM_RESULT_LOG_C @i_user_no		,
													@i_user_exp			,
													@i_user_money		,
													@i_kill_cnt			,
													@i_death_cnt		,
													@i_h_kill_cnt		,
													@i_h_death_cnt		,
													@i_win_cnt			,
													@i_lose_cnt			,
													@i_draw_cnt			,
													@i_ServerID			,
													@i_room_no			,
													@v_upt_time			,
													@o_level_no 		,
													@o_level_name		,
													@o_user_exp			, 
													@o_user_money		, 
													@o_kill_cnt			,
													@o_death_cnt		, 
													@o_h_kill_cnt		,
													@o_h_death_cnt		,
													@o_win_cnt			,
													@o_lose_cnt			,
													@o_draw_cnt			,
													@o_max_kill_cnt		,
													@o_max_h_kill_cnt	,
													@o_user_rank		,
													@i_equipment1		,
													@i_equipment2		,
													@i_equipment3		,
													@i_equipment4		,
													@i_equipment5		,
													@i_equipment6		,
													@i_new_user_flag	,
													@i_reason_sort		,
													@v_in_sp_rtn 	OUTPUT 
	RETURN 
END








GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_GS_GM_ROOM_LOG_C    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/

/******************************************************************************
   name 		:	(SP)SP_GS_GM_ROOM_LOG_C
   description 	:	game-room-log create
   reference 	:	GM_ROOM_LOG, SP_CM_GetSeqNo_Day
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> argument error
				 	-2 -> result_no ALTER  error
					-3 -> insert sql error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-06-30  박정식           1. 생성
 ******************************************************************************/
GO
CREATE PROCEDURE [SP_GS_GM_ROOM_LOG_C]
	@i_ServerID			CHAR(4)		,
	@i_room_no			INT			,
	@i_room_secret_flag	TINYINT		,
	@i_join_user_count	TINYINT		,
	@i_map_code			TINYINT		,
	@i_time_limit		TINYINT		,
	@i_kill_limit		TINYINT		,
	@i_round_limit		TINYINT		,
	@i_join_in_battle	TINYINT		,
	@i_team_balance		TINYINT		,
	@i_host_user_no		VARCHAR(14)	,
	@i_host_ip_addr		VARCHAR(15)	,
	@o_sp_rtn			INT		OUTPUT
AS
BEGIN

	EXEC SALOGDB.dbo.SP_GM_ROOM_LOG_C	@i_ServerID	,
													@i_room_no			,
													@i_room_secret_flag	,
													@i_join_user_count	,
													@i_map_code			,
													@i_time_limit		,
													@i_kill_limit		,
													@i_round_limit		,
													@i_join_in_battle	,
													@i_team_balance		,
													@i_host_user_no		,
													@i_host_ip_addr		,
													@o_sp_rtn		OUTPUT

END




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_GS_GM_ServerStatus_R    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/


/******************************************************************************
   name 		:	(SP)SP_GS_GM_ServerStatus_R
   description 	:	게임서버 스타트
   reference 	:	ServerStatus
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> 입력값 오류
					-2 -> 0 Row(s) Affected 오류
					-3 -> SELECT 오류
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-05-27  박정식			1. create
 ******************************************************************************/
GO
CREATE    PROCEDURE [SP_GS_GM_ServerStatus_R]
	@i_ServerIP		VARCHAR(15)		,
	@i_ServerPort	INT				,
	@o_ServerID		CHAR(4)			OUT	,
	@o_ServerName	NVARCHAR(20)	OUT	,
	@o_sp_rtn		INT				OUT
AS
BEGIN
	--***********************************
	-- 1. argument validate
    --***********************************
	SELECT @i_ServerIP = ISNULL(@i_ServerIP   , '')
	SELECT @i_ServerPort = ISNULL(@i_ServerPort   , -1)
	IF	Len(@i_ServerIP) < 1 OR @i_ServerPort < 0
	BEGIN
		SELECT @o_sp_rtn = -1
		RETURN
	END
	--***********************************
	-- 2. eval value
    --***********************************
	SELECT	@o_ServerID = ServerID		,
			@o_ServerName = ServerName	
	FROM	ServerStatus
	WHERE	ServerIP = @i_ServerIP
			AND ServerPort = @i_ServerPort

	IF @@ROWCOUNT <> 1 BEGIN
		SELECT @o_sp_rtn = -2
		RETURN
	END
	
	IF @@ERROR <> 0 BEGIN
		SELECT @o_sp_rtn = -3
		RETURN
	END

	EXEC SP_GS_MB_LOGOUT_ALL 0, @o_ServerID, NULL
	
	SELECT @o_sp_rtn = 0
END




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_GS_GM_ServerStatus_U    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/

/******************************************************************************
   name 		:	(SP)SP_GS_GM_ServerStatus_R
   description 	:	CurrentUser UPDATE
   reference 	:	ServerStatus
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> 입력값 오류
					-2 -> 0 Row(s) Affected
					-3 -> UPDATE 오류
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-05-27  박정식			1. create
 ******************************************************************************/
GO
CREATE  PROCEDURE [SP_GS_GM_ServerStatus_U]
	@i_ServerID		CHAR(4)		,
	@i_UserNum		INT			,
	@o_sp_rtn		INT		OUT
AS

BEGIN

	--***********************************
	-- 1. argument validate
    --***********************************
	SELECT @i_ServerID = ISNULL(@i_ServerID   , '')
	IF	Len(@i_ServerID) < 1
	BEGIN
		SELECT @o_sp_rtn = -1
		RETURN
	END

	BEGIN TRAN

	--***********************************
	-- 2. Update CurrentUser
    --***********************************
	UPDATE	ServerStatus
	SET		UserNum = @i_UserNum
	WHERE	ServerID = @i_ServerID

	IF @@ROWCOUNT <> 1 BEGIN
		SELECT @o_sp_rtn = -2
		ROLLBACK TRAN
		RETURN
	END

	IF @@ERROR <> 0 BEGIN
		SELECT @o_sp_rtn = -3
		ROLLBACK TRAN
		RETURN
	END
	
	COMMIT TRAN 

	SELECT @o_sp_rtn = 0

	EXEC SALOGDB.dbo.SP_GM_ServerStatus_LOG_C	@i_ServerID, 
															'C',
															@i_UserNum,
															NULL,
															NULL,
															NULL

END


			




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF


/****** 개체: 저장 프로시저 dbo.SP_GS_INIT_USERINFO_U    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name   		: (SP)SP_GS_INIT_USERINFO_U
   description  : (game-server) save character info, update nickname (캐릭터 저장, 별명 변경)
   reference  	: GM_RESULT, SP_GM_RESULT_C
   result   	: @sp_rtn
					0	: Success.
					-1  : argument error.
					-11 : nickname update SP argument error.
					-12 : duplicate nickname error.
					-13 : nickname update-sql error.
					-21 : character info save SP argument error.
					-22 : character info update-sql error.
					-23 : character info insert-sql error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-04-02  CJH              1. create
 ******************************************************************************/
GO
CREATE  PROC [SP_GS_INIT_USERINFO_U]
(
	--입력파라메터
	@i_user_no			varchar(20) ,	--회원번호
	@i_user_nick		nvarchar(40),	--닉네임
	@i_a_model_id		int   		,	--A team model_id 		(-1)인 경우 UPDATE 안됨
	@i_a_headskin_id	int   		,	--A team headskin_id	(-1)인 경우 UPDATE 안됨
	@i_a_bodyskin_id	int   		,	--A team bodyskin_id	(-1)인 경우 UPDATE 안됨
	@i_b_model_id		int   		,	--B team model_i		(-1)인 경우 UPDATE 안됨
	@i_b_headskin_id	int   		,	--B team headskin_id	(-1)인 경우 UPDATE 안됨
	@i_b_bodyskin_id	int   		,	--B team bodyskin_id	(-1)인 경우 UPDATE 안됨
	--출력파라메터
	@o_sp_rtn			int   OUTPUT	--리턴값
) 
AS
DECLARE 
	@v_row_cnt			int			,
	@v_upt_time			datetime	,
	@v_in_sp_rtn		int 
BEGIN
	SET @o_sp_rtn = -1
	
	--argument validate
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	/*****************************
     * 1. update nickname 
     *****************************/
	SET @i_user_nick = RTrim(IsNull(@i_user_nick, ''))
	IF Len(@i_user_nick) > 0
	BEGIN
		EXEC [SP_GS_MB_USER_NICK_U] @i_user_no, @i_user_nick, @v_in_sp_rtn OUTPUT 
		IF @v_in_sp_rtn <> 0 
		BEGIN
			SET @o_sp_rtn = @v_in_sp_rtn
			RETURN
		END
	END
	/*****************************
     * 2. save character info
     *****************************/
	IF 	(@i_a_model_id >-1) OR (@i_a_headskin_id >-1) OR (@i_a_bodyskin_id >-1) OR 
		(@i_b_model_id >-1) OR (@i_b_headskin_id >-1) OR (@i_b_bodyskin_id >-1)
	BEGIN
		-- 매개 변수 값 설정
		EXEC [SP_GS_GM_CHARACTER_U] 
						@i_user_no			, 
						@i_a_model_id		, 
						@i_a_headskin_id	, 
						@i_a_bodyskin_id	, 
						@i_b_model_id		, 
						@i_b_headskin_id	, 
						@i_b_bodyskin_id	, 
						@v_in_sp_rtn 		OUTPUT 
		IF @v_in_sp_rtn <> 0 
		BEGIN
			SET @o_sp_rtn = @v_in_sp_rtn
			RETURN
		END
	END
	SET @o_sp_rtn = 0
	RETURN 
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF



/****** 개체: 저장 프로시저 dbo.SP_GS_MB_LOGIN    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/


/******************************************************************************
   name 		:	(SP)SP_GS_MB_LOGIN
   description 	:	game Login
   reference 	:	MB_USR, GM_CONN_LOG
   result 		:	@o_sp_rtn
					2 -> nickname null error
				 	1 -> login_flag error
					0  -> success
					-1 -> argument error
				 	-2 -> user_check error
					-4 -> insert sql error
					-12-> character info null error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  HJW              1. create
   1.1        2005-01-26  CJH              @v_login_flag <> 0  ->> @v_login_flag <> '0'
   1.2        2005-02-14  CJH              modify @i_login_flag type(char(1) -> int)
   1.3		  2005-04-01  CJH			   add character_info
   1.4		  2005-04-12  CJH			   default set character_info field (-1)
   1.5		  2005-05-23  litra			   Linked Server 관련해서 수정
   1.6		  2005-06-30  litra			   인아웃 인수 스펙 수정
 ******************************************************************************/
GO
CREATE                 PROC [SP_GS_MB_LOGIN](
	@i_user_no			varchar(20)		,
	@i_login_flag		int				,
	@i_ipt_ip_addr		varchar(15)		,
	@i_ServerID			CHAR(4)			= NULL	,
	@i_comm				VARCHAR(600)	= NULL	,
	---Character_Info
	@o_user_nick		nvarchar(40)	OUTPUT 	,	-- nickname(닉네임)
	@o_a_model_id		int   			OUTPUT 	,	-- A Team Model ID
	@o_a_headskin_id	int   			OUTPUT 	,	-- A Team Head skin ID
	@o_a_bodyskin_id	int   			OUTPUT 	,	-- A Team Body skin ID
	@o_b_model_id		int   			OUTPUT 	,	-- B Team Model ID
	@o_b_headskin_id	int   			OUTPUT 	,	-- B Team Head skin ID
	@o_b_bodyskin_id	int   			OUTPUT 	,	-- B Team Body skin ID
	@o_conn_no			CHAR(16)		OUTPUT	,
	@o_sp_rtn			int			OUTPUT		,
	@o_user_type		int				OUTPUT
)
AS
DECLARE	
	@v_ipt_time			datetime,
	@v_login_flag		int	
BEGIN
	SELECT @o_sp_rtn = -1
	SELECT @o_a_model_id 	= -1
	SELECT @o_a_headskin_id = -1
	SELECT @o_a_bodyskin_id = -1
	SELECT @o_b_model_id 	= -1
	SELECT @o_b_headskin_id = -1
	SELECT @o_b_bodyskin_id = -1
	SELECT @o_user_type		= 0
	SET @v_ipt_time = GetDate()
	
	--***********************************
	-- 1. argument validate
    --***********************************
	SET @i_user_no 	 = ISNULL(@i_user_no   , '')
	IF	Len(@i_user_no ) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	--***********************************
	-- 2. login_flag check
    --***********************************
	SELECT 	@v_login_flag	= login_flag	,
			@o_user_nick	= user_nick		,
			@o_user_type	= user_type
	FROM	mb_usr WITH(NOLOCK)
	WHERE 	user_no = @i_user_no

	-- user exist check
	IF @@ROWCOUNT = 0
		BEGIN
			SET @o_sp_rtn = -2
			PRINT 'mb_usr表中没有该角色' 
			RETURN
		END

	-- login_flag check
	IF @v_login_flag <> 0
		BEGIN
			SET @o_sp_rtn = 1
			PRINT '该角色已经在游戏中'
			RETURN
		END

	/*별명검사*/
	SET @o_user_nick = RTrim(@o_user_nick)
	SET @o_user_nick = IsNull(@o_user_nick, '')
	IF @o_user_nick IS NULL OR Len(@o_user_nick) < 1
	BEGIN
		SET @o_sp_rtn = 2
		RETURN
	END
	

	/*캐릭터정보 조회*/
	SELECT 	@o_a_model_id	 = a_model_id	, 
			@o_a_headskin_id = a_headskin_id,  
			@o_a_bodyskin_id = a_bodyskin_id,  
			@o_b_model_id	 = b_model_id	, 
			@o_b_headskin_id = b_headskin_id,  
			@o_b_bodyskin_id = b_bodyskin_id  
	FROM	GM_CHARACTER
	WHERE	user_no = @i_user_no

	SELECT @o_a_model_id 	= IsNull(@o_a_model_id 	 , -1)
	SELECT @o_a_headskin_id = IsNull(@o_a_headskin_id, -1)
	SELECT @o_a_bodyskin_id = IsNull(@o_a_bodyskin_id, -1)
	SELECT @o_b_model_id 	= IsNull(@o_b_model_id 	 , -1)
	SELECT @o_b_headskin_id = IsNull(@o_b_headskin_id, -1)
	SELECT @o_b_bodyskin_id = IsNull(@o_b_bodyskin_id, -1)

	IF @@RowCount < 1 OR @o_a_model_id = -1 OR @o_b_model_id =-1
	BEGIN
		SELECT @o_a_model_id 	= -1
		SELECT @o_a_headskin_id = -1
		SELECT @o_a_bodyskin_id = -1
		SELECT @o_b_model_id 	= -1
		SELECT @o_b_headskin_id = -1
		SELECT @o_b_bodyskin_id = -1
		SET @o_sp_rtn = -12
		SET @o_sp_rtn = 2
		PRINT 'GM_CHARACTER没有该角色内容'
		RETURN
	END

	--***********************************
	-- 2. mb_usr update
    --***********************************
	BEGIN TRAN
	UPDATE	mb_usr SET 
			login_flag	= @i_login_flag	,
			login_time	= @v_ipt_time	,
			ServerID	= @i_ServerID	,
			ipt_ip_addr	= @i_ipt_ip_addr
	WHERE 	user_no 	= @i_user_no
	
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -4
		RETURN
	END
	COMMIT TRAN

	PRINT 'step3'	
	--***********************************
	-- 3. connection log insert
    --***********************************
	--EXEC LSV_SALOGDB.SALOGDB.dbo.SP_GM_CONN_LOG_C @i_user_no, @i_ServerID, '1', @i_login_flag, @i_ipt_ip_addr, @v_ipt_time, @o_sp_rtn OUTPUT
	EXEC SALOGDB.dbo.SP_GM_CONN_LOG_C	NULL,
														@i_user_no, 
														@i_ServerID, 
														'1', 
														@i_login_flag, 
														@i_ipt_ip_addr, 
														@v_ipt_time, 
														@i_comm,
														@o_conn_no 	OUTPUT, 
														@o_sp_rtn 	OUTPUT
	
	SET @o_sp_rtn = 0
PRINT 'step4'	
	RETURN
	
END







GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_GS_MB_LOGIN_NETMARBLE    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/



/******************************************************************************
   name 		:	(SP)SP_GS_MB_LOGIN
   description 	:	game Login
   reference 	:	MB_USR, GM_CONN_LOG
   result 		:	@o_sp_rtn
					2 -> nickname null error
				 	1 -> login_flag error
					0  -> success
					-1 -> argument error
				 	-2 -> user_check error
					-4 -> insert sql error
					-5 -> SP_MB_USR_C 에러
					-12-> character info null error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-06-11  박정식            1. 초기생성
   1.2        2005-06-15  박정식           	1. @i_ServerID CHAR(4) 추가
   1.6		  2005-06-30  litra			   	인아웃 인수 스펙 수정
 ******************************************************************************/
GO
CREATE           PROC [SP_GS_MB_LOGIN_NETMARBLE](
	@i_user_id			NVARCHAR(40)	,
	@i_user_no			varchar(20)		,
	@i_user_age			INT				,
	@i_user_name		NVARCHAR(20)	,
	@i_user_sex			CHAR(1)			,
	@i_login_flag		int				,
	@i_ipt_ip_addr		varchar(15)		,
	@i_ServerID			CHAR(4)			= NULL		,
	@i_comm				VARCHAR(600)	= NULL	,
	---Character_Info
	@o_user_nick		nvarchar(40)	OUTPUT ,	-- nickname(닉네임)
	@o_a_model_id		int   			OUTPUT ,	-- A Team Model ID
	@o_a_headskin_id	int   			OUTPUT ,	-- A Team Head skin ID
	@o_a_bodyskin_id	int   			OUTPUT ,	-- A Team Body skin ID
	@o_b_model_id		int   			OUTPUT ,	-- B Team Model ID
	@o_b_headskin_id	int   			OUTPUT ,	-- B Team Head skin ID
	@o_b_bodyskin_id	int   			OUTPUT ,	-- B Team Body skin ID
	@o_conn_no			CHAR(16)		OUTPUT	,
	@o_sp_rtn			int			OUTPUT		
)
AS
DECLARE	
	@v_count			INT,
	@v_ipt_time			datetime,
	@v_login_flag		int	
BEGIN
	SELECT @o_sp_rtn = -1
	SELECT @o_a_model_id 	= -1
	SELECT @o_a_headskin_id = -1
	SELECT @o_a_bodyskin_id = -1
	SELECT @o_b_model_id 	= -1
	SELECT @o_b_headskin_id = -1
	SELECT @o_b_bodyskin_id = -1
	SET @v_ipt_time = GetDate()
	
	--***********************************
	-- 1. argument validate
    --***********************************
	SET @i_user_no 	 = ISNULL(@i_user_no   , '')
	IF	Len(@i_user_no ) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	--***********************************
	-- 1. 기존사용자인지 판단해서 아닐경우 생성
    --***********************************
	SELECT	@v_count = COUNT(*)
	FROM	MB_USR
	WHERE	user_no = @i_user_no
	IF @v_count = 0 BEGIN
		EXEC SP_MB_USR_C	@i_user_no		,
							@i_user_id		,
							@i_user_name	,
							@i_user_age		,
							NULL			,
							NULL			,
							@i_user_sex		,
							'0'				,
							@v_ipt_time		,
							@i_ipt_ip_addr	,
							@o_sp_rtn 	OUT
		
		IF @o_sp_rtn <> 0 BEGIN
			SELECT @o_sp_rtn = -5
			ROLLBACK TRAN
			RETURN
		END
	END
	
	--***********************************
	-- 2. login_flag check
    --***********************************
	SELECT 	@v_login_flag	= login_flag	,
			@o_user_nick	= user_nick
	FROM	mb_usr WITH(NOLOCK)
	WHERE 	user_no = @i_user_no
	
	-- user exist check
	IF @@ROWCOUNT = 0
		BEGIN
			SET @o_sp_rtn = -2
			RETURN
		END
	-- login_flag check
	
	IF @v_login_flag <> 0
		BEGIN
			SET @o_sp_rtn = 1
			RETURN
		END
	
	/*별명검사*/
	SET @o_user_nick = RTrim(@o_user_nick)
	SET @o_user_nick = IsNull(@o_user_nick, '')
	IF @o_user_nick IS NULL OR Len(@o_user_nick) < 1
	BEGIN
		SET @o_sp_rtn = 2
		RETURN
	END
	/*캐릭터정보 조회*/
	SELECT 	@o_a_model_id	 = a_model_id	, 
			@o_a_headskin_id = a_headskin_id,  
			@o_a_bodyskin_id = a_bodyskin_id,  
			@o_b_model_id	 = b_model_id	, 
			@o_b_headskin_id = b_headskin_id,  
			@o_b_bodyskin_id = b_bodyskin_id  
	FROM	GM_CHARACTER
	WHERE	user_no = @i_user_no
	SELECT @o_a_model_id 	= IsNull(@o_a_model_id 	 , -1)
	SELECT @o_a_headskin_id = IsNull(@o_a_headskin_id, -1)
	SELECT @o_a_bodyskin_id = IsNull(@o_a_bodyskin_id, -1)
	SELECT @o_b_model_id 	= IsNull(@o_b_model_id 	 , -1)
	SELECT @o_b_headskin_id = IsNull(@o_b_headskin_id, -1)
	SELECT @o_b_bodyskin_id = IsNull(@o_b_bodyskin_id, -1)
	IF @@RowCount < 1 OR @o_a_model_id = -1 OR @o_b_model_id =-1
	BEGIN
		SELECT @o_a_model_id 	= -1
		SELECT @o_a_headskin_id = -1
		SELECT @o_a_bodyskin_id = -1
		SELECT @o_b_model_id 	= -1
		SELECT @o_b_headskin_id = -1
		SELECT @o_b_bodyskin_id = -1
		SET @o_sp_rtn = -12
		RETURN
	END
	
	--***********************************
	-- 2. mb_usr update
    --***********************************
	BEGIN TRAN
	UPDATE	mb_usr SET 
			login_flag	= @i_login_flag	,
			login_time	= @v_ipt_time	,
			ServerID	= @i_ServerID	,
			ipt_ip_addr	= @i_ipt_ip_addr
	WHERE 	user_no 	= @i_user_no
	
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -4
		RETURN
	END
	COMMIT TRAN
	
	--***********************************
	-- 3. connection log insert
    --***********************************
	--EXEC LSV_SALOGDB.SALOGDB.dbo.SP_GM_CONN_LOG_C @i_user_no, @i_ServerID, '1', @i_login_flag, @i_ipt_ip_addr, @v_ipt_time, @o_sp_rtn OUTPUT
	EXEC LSV_SALOGDB_TEST.TSALOGDB.dbo.SP_GM_CONN_LOG_C	NULL,
														@i_user_no, 
														@i_ServerID, 
														'1', 
														@i_login_flag, 
														@i_ipt_ip_addr, 
														@v_ipt_time, 
														@i_comm,
														@o_conn_no 	OUTPUT, 
														@o_sp_rtn 	OUTPUT
	
	SET @o_sp_rtn = 0
	RETURN
	
END





GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF



/****** 개체: 저장 프로시저 dbo.SP_GS_MB_LOGIN_SWC    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/


/******************************************************************************
   name 		:	(SP)SP_GS_MB_LOGIN_SWC
   description 	:	game Login
   reference 	:	MB_USR, GM_CONN_LOG
   result 		:	@o_sp_rtn
					2 -> nickname null error
				 	1 -> login_flag error
					0  -> success
					-1 -> argument error
				 	-2 -> wrong id
				 	-3 -> wrong password
					-4 -> insert sql error
					-5 -> abused player
					-6 -> illegal program detected
					-7 -> bad player
					-12-> character info null error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  HJW              1. create
   1.1        2005-01-26  CJH              @v_login_flag <> 0  ->> @v_login_flag <> '0'
   1.2        2005-02-14  CJH              modify @i_login_flag type(char(1) -> int)
   1.3		  2005-04-01  CJH			   add character_info
   1.4		  2005-04-12  CJH			   default set character_info field (-1)
   1.5		  2005-05-23  litra			   Linked Server 관련해서 수정
   1.6		  2005-06-30  litra			   인아웃 인수 스펙 수정
   1.7		  2015-11-15  SWC CSPROJ	   유저 타입 추가. (0 -> 일반 유저, 1 -> 최고관리자), 밴 로그 추가
 ******************************************************************************/
GO
CREATE                 PROC [SP_GS_MB_LOGIN_SWC](
	@i_user_name		varchar(20)		,
	@i_user_pass		varchar(20)		,
	@i_login_flag		int				,
	@i_ipt_ip_addr		varchar(15)		,
	@i_ServerID			CHAR(4)			= NULL	,
	@i_comm				VARCHAR(600)	= NULL	,
	---Character_Info
	@o_user_no			varchar(20)		OUTPUT 	,	-- user no
	@o_user_nick		nvarchar(40)	OUTPUT 	,	-- nickname(닉네임)
	@o_a_model_id		int   			OUTPUT 	,	-- A Team Model ID
	@o_a_headskin_id	int   			OUTPUT 	,	-- A Team Head skin ID
	@o_a_bodyskin_id	int   			OUTPUT 	,	-- A Team Body skin ID
	@o_b_model_id		int   			OUTPUT 	,	-- B Team Model ID
	@o_b_headskin_id	int   			OUTPUT 	,	-- B Team Head skin ID
	@o_b_bodyskin_id	int   			OUTPUT 	,	-- B Team Body skin ID
	@o_conn_no			CHAR(16)		OUTPUT	,
	@o_sp_rtn			int				OUTPUT	,
	@o_user_type		int				OUTPUT	,	-- user type
	@o_bad_player_log	nvarchar(200)	OUTPUT
)
AS
DECLARE	
	@v_ipt_time			datetime,
	@v_login_flag		int,
	@v_db_user_pass		varchar(20)
BEGIN
	SELECT @o_sp_rtn = -1
	SELECT @o_a_model_id 	= -1
	SELECT @o_a_headskin_id = -1
	SELECT @o_a_bodyskin_id = -1
	SELECT @o_b_model_id 	= -1
	SELECT @o_b_headskin_id = -1
	SELECT @o_b_bodyskin_id = -1
	SELECT @o_user_type = 0
	SET @v_ipt_time = GetDate()
	
	--***********************************
	-- 1. argument validate
    --***********************************
	SET @i_user_name 	 = ISNULL(@i_user_name   , '')
	IF	Len(@i_user_name ) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	SET @i_user_pass 	 = ISNULL(@i_user_pass   , '')
	IF	Len(@i_user_pass ) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	--***********************************
	-- 2. login_flag check
    --***********************************
	SELECT 	@v_login_flag	= login_flag	,
			@o_user_no		= user_no,
			@o_user_nick	= user_nick,
			@v_db_user_pass = user_pwd,
			@o_user_type	= user_type,
			@o_bad_player_log	= bad_player_log
	FROM	mb_usr WITH(NOLOCK)
	WHERE 	user_id = @i_user_name 

	-- user exist check
	IF @@ROWCOUNT = 0
		BEGIN
			SET @o_sp_rtn = -2
			PRINT 'mb_usr表中没有该角色' 
			RETURN
		END

	-- login_flag check
	IF @v_login_flag <> 0
		BEGIN
			SET @o_sp_rtn = 1
			PRINT '该角色已经在游戏中'
			RETURN
		END
		
	IF @v_db_user_pass < @i_user_pass
		OR @v_db_user_pass > @i_user_pass 
		BEGIN
			SET @o_sp_rtn = -3
			RETURN
		END
	
	SET @o_bad_player_log = RTrim(@o_bad_player_log)
	SET @o_bad_player_log = IsNull(@o_bad_player_log, '')
	IF @o_bad_player_log IS NOT NULL AND Len(@o_bad_player_log) > 0
	BEGIN
		SET @o_sp_rtn = -7
		RETURN
	END

	/*별명검사*/
	SET @o_user_nick = RTrim(@o_user_nick)
	SET @o_user_nick = IsNull(@o_user_nick, '')
	IF @o_user_nick IS NULL OR Len(@o_user_nick) < 1
	BEGIN
		SET @o_sp_rtn = 2
		RETURN
	END
	

	/*캐릭터정보 조회*/
	SELECT 	@o_a_model_id	 = a_model_id	, 
			@o_a_headskin_id = a_headskin_id,  
			@o_a_bodyskin_id = a_bodyskin_id,  
			@o_b_model_id	 = b_model_id	, 
			@o_b_headskin_id = b_headskin_id,  
			@o_b_bodyskin_id = b_bodyskin_id  
	FROM	GM_CHARACTER
	WHERE	user_no = @o_user_no

	SELECT @o_a_model_id 	= IsNull(@o_a_model_id 	 , -1)
	SELECT @o_a_headskin_id = IsNull(@o_a_headskin_id, -1)
	SELECT @o_a_bodyskin_id = IsNull(@o_a_bodyskin_id, -1)
	SELECT @o_b_model_id 	= IsNull(@o_b_model_id 	 , -1)
	SELECT @o_b_headskin_id = IsNull(@o_b_headskin_id, -1)
	SELECT @o_b_bodyskin_id = IsNull(@o_b_bodyskin_id, -1)

	IF @@RowCount < 1 OR @o_a_model_id = -1 OR @o_b_model_id =-1
	BEGIN
		SELECT @o_a_model_id 	= -1
		SELECT @o_a_headskin_id = -1
		SELECT @o_a_bodyskin_id = -1
		SELECT @o_b_model_id 	= -1
		SELECT @o_b_headskin_id = -1
		SELECT @o_b_bodyskin_id = -1
		SET @o_sp_rtn = -12
		SET @o_sp_rtn = 2
		PRINT 'GM_CHARACTER没有该角色内容'
		RETURN
	END

	--***********************************
	-- 2. mb_usr update
    --***********************************
	BEGIN TRAN
	UPDATE	mb_usr SET 
			login_flag	= @i_login_flag	,
			login_time	= @v_ipt_time	,
			ServerID	= @i_ServerID	,
			ipt_ip_addr	= @i_ipt_ip_addr
	WHERE 	user_no 	= @o_user_no
	
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -4
		RETURN
	END
	COMMIT TRAN

	PRINT 'step3'	
	--***********************************
	-- 3. connection log insert
    --***********************************
	--EXEC LSV_SALOGDB.SALOGDB.dbo.SP_GM_CONN_LOG_C @i_user_no, @i_ServerID, '1', @i_login_flag, @i_ipt_ip_addr, @v_ipt_time, @o_sp_rtn OUTPUT
	EXEC SALOGDB.dbo.SP_GM_CONN_LOG_C	NULL,
														@o_user_no, 
														@i_ServerID, 
														'1', 
														@i_login_flag, 
														@i_ipt_ip_addr, 
														@v_ipt_time, 
														@i_comm,
														@o_conn_no 	OUTPUT, 
														@o_sp_rtn 	OUTPUT
	
	SET @o_sp_rtn = 0
PRINT 'step4'	
	RETURN
	
END







GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_GS_MB_LOGOUT    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/






/******************************************************************************
   name 		:	(SP)SP_GS_MB_LOGOUT
   description 	:	game Logout
   reference 	:	MB_USR, GM_CONN_LOG
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> argument error
				 	-2 -> user_check error
				 	-3 -> login_flag error
					-4 -> update sql error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-19  HJW              1. create
   1.0        2005-01-26  CJH              @v_login_flag <> 1  ->> @v_login_flag <> '0'
   1.1        2005-02-14  CJH              @i_login_flag type modify (char(1) -> int)
   1.5		  2005-05-23  litra			   Linked Server 관련해서 수정
   1.3        2005-06-30  박정식           1. @i_conn no 추가
											(로그인타임과 로그아웃타임을 한 로우에)
 ******************************************************************************/
GO
CREATE                    PROC [SP_GS_MB_LOGOUT]
(
	@i_conn_no			CHAR(14)		,
	@i_user_no			varchar(20)		,
	@i_login_flag		int				,	--0
	@i_ipt_ip_addr		varchar(15)		,
	@i_ServerID			CHAR(4)		= NULL		,
	@o_sp_rtn			int			OUTPUT		
)
AS
DECLARE	
	@v_ipt_time			datetime,
	@v_login_flag		char(1)	
BEGIN
	SET @o_sp_rtn = -1
	SET @v_ipt_time = GetDate()
	
	--***********************************
	-- 1. argument validate
    --***********************************
	SET @i_user_no 	 = ISNULL(@i_user_no   , '')
	IF	Len(@i_user_no ) < 1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	--***********************************
	-- 2. login_flag check
    --***********************************
	SELECT 	@v_login_flag = login_flag
	FROM 	mb_usr WITH(NOLOCK)
	WHERE	user_no = @i_user_no
	
	-- user exist check
	IF @@ROWCOUNT = 0
		BEGIN
			SET @o_sp_rtn = -2
			RETURN
		END
	-- login_flag check
	/*
	IF @v_login_flag <> 0
		BEGIN
			SET @o_sp_rtn = -3
			RETURN
		END
	*/
	--***********************************
	-- 2. mb_usr update
    --***********************************
	BEGIN TRAN
	UPDATE	mb_usr SET 
			login_flag	= 0				,		--@i_login_flag
			logout_time	= @v_ipt_time	,
			ServerID	= NULL			,
			ipt_ip_addr	= @i_ipt_ip_addr
	WHERE	user_no 	= @i_user_no
	
	
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -4
		RETURN
	END
	COMMIT TRAN
	
	--***********************************
	-- 3. connection log insert
    --***********************************
	--EXEC LSV_SALOGDB.SALOGDB.dbo.SP_GM_CONN_LOG_C @i_user_no, @i_ServerID, 0, @i_login_flag, @i_ipt_ip_addr, @v_ipt_time, @o_sp_rtn OUTPUT
	EXEC SALOGDB.dbo.SP_GM_CONN_LOG_C	@i_conn_no,
														@i_user_no, 
														@i_ServerID, 
														'0', 
														@i_login_flag, 
														@i_ipt_ip_addr, 
														@v_ipt_time, 
														NULL,	--@i_comm,
														NULL,	--@o_conn_no 	OUTPUT, 
														NULL	--@o_sp_rtn 	OUTPUT
	
	SET @o_sp_rtn = 0
	RETURN
	
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_GS_MB_LOGOUT_ALL    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/

/******************************************************************************
   name 		:	(SP)SP_GS_MB_LOGOUT_ALL
   description 	:	game Logout all
   reference 	:	MB_USR
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> argument error
				 	-2 -> update sql error(all channel)
				 	-3 -> update sql error(that channel)
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-14  CJH              1. create
 ******************************************************************************/
GO
CREATE   PROC [SP_GS_MB_LOGOUT_ALL]
(
	@i_login_flag		int				,	--0:All channel termination, @i_login_flag>0 : That channel termination.
	@i_ServerID			CHAR(4)	= NULL	,
	@o_sp_rtn			int		OUTPUT		
)
AS
DECLARE	
	@v_ipt_time			datetime,
	@v_login_flag		char(1)	
BEGIN
	SET @o_sp_rtn = -1
	--***********************************
	-- 1. argument validate
    --***********************************
	SET @i_login_flag = ISNULL(@i_login_flag, -1)
	IF	@i_login_flag < -1
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	
	--***********************************
	-- 2. mb_usr.login_flag update
    --***********************************
	BEGIN TRAN
	IF @i_login_flag = 0 
	BEGIN			--전체채널 로그아웃(All channel termination)
		UPDATE 	MB_USR 	SET 
				login_flag	= 0	
		WHERE	login_flag  > 0
		IF @@Error <> 0 
		BEGIN
			ROLLBACK TRAN
			SET @o_sp_rtn = -2
			RETURN
		END
	END
	ELSE			
	BEGIN			--해당채널 로그아웃(That(=@i_login_flag) channel termination.)
		UPDATE 	MB_USR 	SET 
				login_flag	= 0	
		WHERE	login_flag = @i_login_flag
		IF @@Error <> 0 
		BEGIN
			ROLLBACK TRAN
			SET @o_sp_rtn = -3
			RETURN
		END
	END
	COMMIT TRAN
	
	SET @o_sp_rtn = 0
	RETURN
END



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF


/****** 개체: 저장 프로시저 dbo.SP_GS_MB_USER_NICK_U    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/

/******************************************************************************
   name   		: (SP)SP_GS_MB_USER_NICK_U
   description  : (game-server) update user_nick (닉네임을 update한다.)
   reference  	: MB_USR
   result   	: @sp_rtn
					0	: 정상
					-11 : argument error.
					-12 : duplicate nickname error.
					-13 : update sql error.
					-14 : 금지단어
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-04-02  CJH              1. create
   1.1        2005-06-14  박정식           1. 금지단어
 ******************************************************************************/
GO
CREATE      PROC [SP_GS_MB_USER_NICK_U]
(
	@i_user_no			varchar(20) 	,
	@i_user_nick		nvarchar(40)	,
	@o_sp_rtn			int   OUTPUT
) 
AS
DECLARE 
	@v_row_cnt			int			,
	@v_upt_time			datetime	
BEGIN
	SET @o_sp_rtn = -11
	
	--argument validate
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -11
		RETURN
	END
	SELECT	@v_row_cnt = COUNT(*)
	FROM	MB_USR
	WHERE	user_nick = @i_user_nick
	AND		user_no	 <> @i_user_no
	IF @v_row_cnt > 0 
	BEGIN
		SET @o_sp_rtn = -12
		RETURN 
	END
	
	/* 금지단어 검사 함수 */
	IF dbo.FN_ExistRestWord(@i_user_nick) = 1 
	BEGIN
		SET @o_sp_rtn = -14
		RETURN
	END

	BEGIN TRAN
	--Execute UPDATE-SQL
	UPDATE  MB_USR SET 
			user_nick	= IsNull(@i_user_nick, '')
	WHERE 	user_no  	= @i_user_no
	IF @@ERROR <> 0 OR @@RowCount < 1
	BEGIN
		SET @o_sp_rtn = -13
		ROLLBACK TRAN
		RETURN 
	END
	
	COMMIT TRAN
	SET @o_sp_rtn = 0
	RETURN 
END



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_MB_GetUserDetail_R    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   이  름 : SP_MB_GetUserDetail_R
   설  명 : 사용자 상세정보
   반환값 : 
   예  제 : 
   수정내역:
   Ver		Date		Author		Description
   ------- 	----------  ---------	------------------------------------
   1.0		2005-06-08  박정식   	1. 초기생성
 ******************************************************************************/
GO
CREATE    PROCEDURE [SP_MB_GetUserDetail_R]
	@i_user_no				NVARCHAR(12)	,
	@o_user_id				NVARCHAR(12)	OUT	,
	@o_user_nick			NVARCHAR(40)	OUT	,
	@o_user_sex				CHAR(1)			OUT	,
	@o_user_name			NVARCHAR(20)	OUT	,
	@o_login_flag			CHAR(1)			OUT	,
	@o_ipt_time				DATETIME		OUT	,
	@o_login_time			DATETIME		OUT	,
	@o_logout_time			DATETIME		OUT	,
	@o_user_exp				BIGINT			OUT	,
	@o_user_money			BIGINT			OUT	,
	@o_kill_cnt				INT				OUT	,
	@o_death_cnt			INT				OUT	,
	@o_h_kill_cnt			INT				OUT	,
	@o_h_death_cnt			INT				OUT	,
	@o_win_cnt				INT				OUT	,
	@o_lose_cnt				INT				OUT	,
	@o_draw_cnt				INT				OUT	,
	@o_result				INT				OUT
AS

BEGIN

	SELECT @o_result = -1

	SELECT	@o_user_id = MU.[user_id],
			@o_user_nick = MU.user_nick,
			@o_user_sex = MU.user_sex,
			@o_user_name = MU.[user_name],
			@o_login_flag = MU.login_flag,
			@o_ipt_time = MU.ipt_time,
			@o_login_time = MU.login_time,
			@o_logout_time = MU.logout_time,
			@o_user_exp = GR.user_exp,
			@o_user_money = GR.user_money,
			@o_kill_cnt = GR.kill_cnt,
			@o_death_cnt = GR.death_cnt,
			@o_h_kill_cnt = GR.h_kill_cnt,
			@o_h_death_cnt = GR.h_death_cnt,
			@o_win_cnt = GR.win_cnt,
			@o_lose_cnt = GR.lose_cnt,
			@o_draw_cnt = GR.draw_cnt
	FROM	MB_USR		MU	,
			GM_RESULT	GR
	WHERE	MU.user_no = GR.user_no
			AND	MU.user_no = @i_user_no

	IF @o_user_id IS NULL BEGIN
		SELECT @o_result = -2
		RETURN
	END

	SELECT @o_result = 0

END
		



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_MB_GetUserList_R    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/


/******************************************************************************
   이  름 : SP_MB_GetUserList_R
   설  명 : 사용자 리스트
   반환값 : 레코드셋
   예  제 : 
   수정내역:
   Ver		Date		Author		Description
   ------- 	----------  ---------	------------------------------------
   1.0		2005-06-08  박정식   	1. 초기생성
 ******************************************************************************/
GO
CREATE     PROCEDURE [SP_MB_GetUserList_R]
	@i_user_id				NVARCHAR(40)	,
	@i_user_nick			NVARCHAR(40)	,
	@i_user_name			NVARCHAR(20)	,
	@i_order_by_column		NVARCHAR(20) = 'MU.user_no '	,
	@i_order_by_direction	NVARCHAR(4) = ' ASC '	,
	@i_page_size			INT				,
	@i_curr_page			INT				,
	@o_row_count			INT	OUT			,
	@o_result				INT	OUT
AS

	DECLARE @v_page_row INT
	DECLARE @v_where_sql NVARCHAR(400)
	DECLARE @v_sql NVARCHAR(2000)

BEGIN

	SELECT @o_result = -1
	SELECT @v_where_sql = ''
	SELECT @v_page_row = @i_page_size * (@i_curr_page - 1)

	IF LEN(@i_user_id) <> 0 AND @i_user_id IS NOT NULL 
		SELECT @v_where_sql = @v_where_sql + N' AND MU.user_id LIKE ''%'' + @i_user_id + ''%'' '

	IF LEN(@i_user_nick) <> 0 AND @i_user_nick IS NOT NULL 
		SELECT @v_where_sql = @v_where_sql + N' AND MU.user_nick LIKE ''%'' + @i_user_nick + ''%'' '

	IF LEN(@i_user_name) <> 0 AND @i_user_name IS NOT NULL 
		SELECT @v_where_sql = @v_where_sql + N' AND MU.user_name LIKE ''%'' + @i_user_name + ''%'' '

	SELECT	@v_sql = N'
		SELECT	@o_row_count = ISNULL(count(*), 0)
		FROM	MB_USR		MU	,
				GM_RESULT	GR
		WHERE	MU.user_no = GR.user_no
		' + @v_where_sql

	EXEC sp_executesql	@v_sql,
						N'	@o_row_count	INT OUTPUT, 
							@i_user_id		NVARCHAR(40),
							@i_user_nick	NVARCHAR(40),
							@i_user_name	NVARCHAR(20)
						',
						@o_row_count OUTPUT, 
						@i_user_id,
						@i_user_nick,
						@i_user_name

	IF @@ERROR <> 0 BEGIN
		SELECT @o_result = -1
		RETURN
	END

	SELECT	@v_sql = N'
		SELECT	TOP ' + CAST(@i_page_size AS VARCHAR) + '
				MU.user_no	,
				MU.user_id	,
				MU.user_nick	,
				MU.[user_name]	,
				GR.user_money	,
				GR.user_exp		,
				GR.kill_cnt		,
				GR.h_kill_cnt	
		FROM	MB_USR		MU	,
				GM_RESULT	GR
		WHERE	MU.user_no = GR.user_no
		' + @v_where_sql + '
				AND MU.user_no NOT IN (	
									SELECT	TOP ' + CAST(@v_page_row AS VARCHAR) + '
											MU.user_no
									FROM	MB_USR		MU	,
											GM_RESULT	GR
									WHERE	MU.user_no = GR.user_no
		'+ @v_where_sql + '
									ORDER BY ' + @i_order_by_column + @i_order_by_direction + '
								)
		ORDER BY ' + @i_order_by_column + @i_order_by_direction 

	EXEC sp_executesql	@v_sql,
						N'	@i_user_id		NVARCHAR(40),
							@i_user_nick	NVARCHAR(40),
							@i_user_name	NVARCHAR(20)
						',
						@i_user_id,
						@i_user_nick,
						@i_user_name

	IF @@ERROR <> 0 BEGIN
		SELECT @o_result = -2
		RETURN
	END
	SELECT @o_result = 0
		
END




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_MB_USR_C    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/

/******************************************************************************
   name 		:	(SP)MB_USR_C
   description 	:	user create
   reference 	:	MB_USR
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> insert error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
   1.1        2005-06-11  박정식           2. 성명, 나이 인수 추가
 ******************************************************************************/
GO
CREATE  PROC [SP_MB_USR_C](
	@i_user_no			varchar(20)		,
	@i_user_id			nvarchar(40)	,
	@i_user_name		NVARCHAR(20)	,
	@i_user_age			INT				,
	@i_user_pwd			nvarchar(20)	,	
	@i_user_nick		nvarchar(40)	,	
	@i_user_sex			char(1)			,
	@i_user_type		char(1)			,	
	@i_ipt_time			datetime		,	
	@i_ipt_ip_addr		varchar(15)		,	
	@o_sp_rtn			int			OUTPUT		
)
AS
BEGIN
	
	BEGIN TRAN
	INSERT INTO MB_USR(
			user_no			,
			user_id			,
			[user_name]		,
			[user_age]		,
			user_pwd		,
			user_nick		,
			user_sex		,
			user_type		,
			login_flag		,
			login_time		,
			logout_time		,
			ipt_time		,
			ipt_ip_addr		
		   )
	VALUES (
			@i_user_no		,
			@i_user_id		,
			@i_user_name	,
			@i_user_age		,
			@i_user_pwd		,
			@i_user_nick	,
			@i_user_sex		,
			@i_user_type	,
			0				,
			NULL			,
			NULL			,
			@i_ipt_time		,
			@i_ipt_ip_addr		 
		   )
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -1
		RETURN
	END
	COMMIT TRAN
	SET @o_sp_rtn = 0
	RETURN
END



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_MB_USR_D    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name 		:	SP_MB_USR_D
   description 	:	user-infomation delete.
   reference 	:	MB_USR
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> insert error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
 ******************************************************************************/
GO
CREATE PROC [SP_MB_USR_D](
	@i_user_no			varchar(20)		,
	@o_sp_rtn			int			OUTPUT		
)
AS
BEGIN
	
	BEGIN TRAN
	DELETE	
	FROM	MB_USR 
	WHERE	user_no = @i_user_no
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -1
		RETURN
	END
	COMMIT TRAN
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_MB_USR_R    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name 		:	(SP)MB_USR_R
   description 	:	user login (web)
   reference 	:	MB_USR
   result 		:	@o_result
					0  -> success
					-1 -> 0 row(s) affected
					-2 -> else
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-23  박정식              1. ALTER  (게임하이 미국지사인가..?)
														(영어난무 ㅋㅋ)
 ******************************************************************************/
GO
CREATE PROCEDURE [SP_MB_USR_R]
	@i_user_id			NVARCHAR(40)		,
	@i_user_pwd			NVARCHAR(20)		,
	@o_user_no			VARCHAR(20)		OUT	,
	@o_user_nick		NVARCHAR(40)	OUT	,
	@o_result			INT				OUT
AS
BEGIN
	SELECT @o_result = -2
	SELECT	@o_user_nick = user_nick	,
			@o_user_no = user_no
	FROM	MB_USR
	WHERE	[user_id] = @i_user_id
			AND [user_pwd] = @i_user_pwd
	IF @@ERROR <> 0 
		RETURN
	IF @o_user_nick IS NULL BEGIN
		SELECT @o_result = -1
		RETURN
	END
	SELECT @o_result = 0
END
--select * from mb_usr


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_MB_USR_R2    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/



/******************************************************************************
   name 		:	(SP)MB_USR_R
   description 	:	user login (web)
   reference 	:	MB_USR
   result 		:	@o_result
					0  -> success
					-1 -> 0 row(s) affected
					-2 -> else
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-02-23  박정식              1. ALTER  (게임하이 미국지사인가..?)
														(영어난무 ㅋㅋ)
   1.1        2005-05-29  박정식              1. 
 ******************************************************************************/
GO
CREATE    PROCEDURE [SP_MB_USR_R2]
	@i_user_id			NVARCHAR(40)		,
--	@i_user_nick		NVARCHAR(40)		,
	@o_user_nick		NVARCHAR(40)	OUT	,
	@o_user_no			VARCHAR(20)		OUT	,
	@o_result			INT				OUT
AS

	DECLARE @o_sp_rtn 	INT
	DECLARE @v_date		DATETIME

BEGIN
	SELECT @o_result = -2
	SELECT @v_date = GETDATE()

	SELECT	@o_user_no = user_no,
			@o_user_nick = user_nick
	FROM	MB_USR
	WHERE	[user_id] = @i_user_id

	IF @@ERROR <> 0 
		RETURN

	IF @o_user_no IS NULL BEGIN

		EXEC SP_MB_USR_C	@i_user_id,
							@i_user_id,
							'',
							0,
							'',
--							@i_user_nick,
							NULL ,
							'0',
							'0',
							@v_date,
							'' ,
							@o_sp_rtn OUT

		SELECT	@o_user_no = @i_user_id

		IF @o_sp_rtn <> 0 BEGIN
			SELECT @o_result = -1
			RETURN
		END

	END

	SELECT @o_result = 0
END
--select * from mb_usr





GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_MB_USR_U    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name 		:	SP_MB_USR_U
   description 	:	user-infomation update
   reference 	:	MB_USR
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> insert error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
   1.1        2005-02-14  CJH              @i_login_flag type modify (char(1) -> int)
 ******************************************************************************/
GO
CREATE    PROC [SP_MB_USR_U](
	@i_user_no			varchar(20)		,
	@i_user_pwd			nvarchar(20)	,	
	@i_user_nick		nvarchar(40)	,	
	@i_user_sex			char(1)			,
	@i_user_type		char(1)			,	
	@i_login_flag		int				,
	@o_sp_rtn			int			OUTPUT		
)
AS
BEGIN
	
	BEGIN TRAN
	UPDATE	MB_USR SET
			user_pwd	= @i_user_pwd	,
			user_nick	= @i_user_nick	,
			user_sex	= @i_user_sex	,
			user_type	= @i_user_type	,
			login_flag	= @i_login_flag	
	WHERE	user_no 	= @i_user_no
	IF @@Error <> 0 
	BEGIN
		ROLLBACK TRAN
		SET @o_sp_rtn = -1
		RETURN
	END
	COMMIT TRAN
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_NM_MB_USR_C    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   name 		:	SP_WB_MB_USR_C
   description 	:	user-infomation create
   reference 	:	MB_USR, FN_ExistUserId, FN_ExistUserNick, 
					SP_CM_GetSeqNo_Day, SP_MB_USR_C
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> insert error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
 ******************************************************************************/
GO
CREATE   PROC [SP_NM_MB_USR_C]
(
	@i_user_id			nvarchar(40)			,
	@i_user_pwd			nvarchar(20)			,	
	@i_user_nick		nvarchar(40)			,	
	@i_user_sex			char(1)					,
	@i_user_type		char(1)					,	
	@i_login_flag		varchar(1)				,
	@i_ipt_ip_addr		varchar(15)				,	
	@o_user_no			varchar(20)		OUTPUT	,
	@o_sp_rtn			int				OUTPUT		
)
AS
DECLARE 
	@v_ipt_time		datetime	,
	@v_rowcnt		int			,
	@v_in_sp_rtn	int
BEGIN
	SET @o_sp_rtn = -1
	--argument validate
	IF	Len(@i_user_id	) < 1 OR 
		Len(@i_user_pwd	) < 1
		
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	IF dbo.FN_ExistUserId(@i_user_id) = 1
	BEGIN
		SET @o_sp_rtn = -2
		RETURN
	END
	SET @v_ipt_time = GetDate()
	EXEC SALOGDB.dbo.SP_CM_GetSeqNo_Day 'MB_USR', @v_ipt_time, 14, @o_user_no OUTPUT, @v_in_sp_rtn OUTPUT
	IF @v_in_sp_rtn <> 0 Or @@Error <> 0 Or @o_user_no IS NULL
	BEGIN
		SET @o_sp_rtn = -4
		RETURN
	END
	EXEC SP_MB_USR_C	@o_user_no		,
						@i_user_id		,
						@i_user_pwd		,
						@i_user_nick	,
						@i_user_sex		,
						@i_user_type	,
						@v_ipt_time		,
						@i_ipt_ip_addr	,
						@v_in_sp_rtn OUTPUT 
	IF @v_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -5
		RETURN 
	END
	EXEC SP_GM_RESULT_C	@o_user_no			,
						4500				,
						0					,
						0					,
						0					,
						0					,
						0					,
						0					,
						0					,
						0					,
						@v_in_sp_rtn OUTPUT 
	
	IF @v_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -6
		RETURN 
	END
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체: 저장 프로시저 dbo.SP_SC_GM_RESULT_LEVEL_U    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/

/******************************************************************************
   name 		:	(SP)SP_SC_GM_RESULT_LEVEL_U
   description 	:	계급 정보 업데이트
   reference 	:	GM_RESULT
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> 초기화 오류
					-11 -> UPDATE 오류
					-12 -> UPDATE 오류
					-13 -> UPDATE 오류
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-07-07  박정식			1. create
 ******************************************************************************/
GO
CREATE  PROCEDURE [SP_SC_GM_RESULT_LEVEL_U]
	@o_sp_rtn		INT	OUT
AS

	DECLARE	@v_seq_no		INT
	DECLARE	@v_level_name	NVARCHAR(20)
	DECLARE	@v_from_exp		INT
	DECLARE	@v_to_exp		INT
	DECLARE	@v_top_ratio	NUMERIC(8, 3)

	DECLARE @v_top_count	INT
	DECLARE @v_count		INT
	DECLARE @v_total_count	INT
	DECLARE @v_sql 			NVARCHAR(2000)

BEGIN

	SELECT @o_sp_rtn = -1
	SELECT @v_total_count = dbo.FN_GetUserCount()

	DECLARE cursor_level CURSOR LOCAL FAST_FORWARD FOR 
		SELECT	seq_no		,
				level_name	,
				from_exp	,
				to_exp		,
				top_ratio
		FROM	GM_LEVEL
		ORDER BY seq_no ASC
	OPEN cursor_level
	FETCH NEXT FROM cursor_level INTO 	@v_seq_no, 
										@v_level_name, 
										@v_from_exp, 
										@v_to_exp, 
										@v_top_ratio

	WHILE @@FETCH_STATUS = 0 BEGIN

		-- 경험치만 가지고 업데이트
		IF @v_top_ratio = 0.000 BEGIN

			UPDATE	GM_RESULT
			SET		level_no = @v_seq_no	,
					level_name = @v_level_name
			WHERE	level_no <> @v_seq_no
					AND (user_exp BETWEEN @v_from_exp AND @v_to_exp)

			IF @@ERROR <> 0 BEGIN
				SELECT @o_sp_rtn = -11
				RETURN
			END

		END
		-- 경험치 top_ratio 두개가지고 업데이트
		ELSE BEGIN
			SELECT	@v_count = COUNT(*)
			FROM	GM_RESULT
			WHERE	user_exp BETWEEN @v_from_exp AND @v_to_exp

			IF @v_top_ratio >= 1.000
				SELECT @v_top_count = @v_count
			ELSE
				SELECT @v_top_count = @v_count * @v_top_ratio

			IF @v_count <= @v_top_count BEGIN

				IF @v_count <> 0
					UPDATE	GM_RESULT
					SET		level_no = @v_seq_no	,
							level_name = @v_level_name
					WHERE	level_no <> @v_seq_no
							AND (user_exp BETWEEN @v_from_exp AND @v_to_exp)

				IF @@ERROR <> 0 BEGIN
					SELECT @o_sp_rtn = -12
					RETURN
				END
	
			END
			ELSE BEGIN

				SELECT @v_sql = '
					UPDATE	GM_RESULT
					SET		level_no = @v_seq_no	,
							level_name = @v_level_name
					WHERE	level_no <> @v_seq_no
							AND (user_exp BETWEEN @v_from_exp AND @v_to_exp)
							AND user_no IN 	(
												SELECT 	TOP ' + CAST(@v_top_count AS VARCHAR) + ' user_no
												FROM	GM_RESULT
												ORDER BY user_exp DESC
											)
					'
				
				EXEC sp_executesql	@v_sql,
									N'	@v_seq_no		INT				,
										@v_level_name	NVARCHAR(20)	,
										@v_from_exp		INT				,
										@v_to_exp		INT
									',
									@v_seq_no		,
									@v_level_name	,
									@v_from_exp		,
									@v_to_exp


				IF @@ERROR <> 0 BEGIN
					SELECT @o_sp_rtn = -13
					RETURN
				END

			END	-- IF @v_count <= @v_top_count BEGIN

		END	-- IF @v_top_ratio = 0.000 BEGIN
	
		FETCH NEXT FROM cursor_level INTO 	@v_seq_no, 
											@v_level_name, 
											@v_from_exp, 
											@v_to_exp, 
											@v_top_ratio
	
	END	-- WHILE @@FETCH_STATUS = 0 BEGIN

	SELECT @o_sp_rtn = 0

END




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF


/******  dbo.SP_ServerInit    ******/

GO
CREATE  PROC [SP_ServerInit](
	@i_ServerIP		VARCHAR(15)		,
	@i_ServerPort	INT				,
	@i_ServerID		CHAR(4)			,
	@i_ServerName	NVARCHAR(20)	,
	@o_sp_rtn		INT				OUT
)
AS
BEGIN	

	SELECT @i_ServerIP = ISNULL(@i_ServerIP   , '')
	SELECT @i_ServerPort = ISNULL(@i_ServerPort   , -1)
	IF	Len(@i_ServerIP) < 1 OR @i_ServerPort < 0
	BEGIN
		SELECT @o_sp_rtn = -1
		RETURN
	END
	SELECT @i_ServerName = ISNULL(@i_ServerIP   , @i_ServerIP + 'DB')	

	select	* from ServerStatus
	WHERE	ServerIP = @i_ServerIP AND ServerPort = @i_ServerPort

	IF @@ROWCOUNT > 1 BEGIN
		SELECT @o_sp_rtn = -2
		RETURN
	END

	IF @@ROWCOUNT < 1 BEGIN TRAN
		INSERT INTO ServerStatus(ServerID,ServerIP,ServerPort,ServerName) 
			VALUES(@i_ServerID,@i_ServerIP,@i_ServerPort,@i_ServerName)
		IF @@Error <> 0 
			BEGIN
			ROLLBACK TRAN
			SET @o_sp_rtn = -1
		RETURN
		END
		COMMIT TRAN
	END
	
RETURN

GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_WB_GM_CHARACTER_D    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name   		: (SP)SP_WB_GM_CHARACTER_D
   description  : (admin-website) delete character info (캐릭터 저장)
   reference  	: GM_RESULT, SP_GM_RESULT_C
   result   	: @sp_rtn
				-1 : argument error.
				-2 : update sql error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-04-12  CJH              1. create
 ******************************************************************************/
GO
CREATE PROC [SP_WB_GM_CHARACTER_D]
(
	@i_user_no			varchar(20) ,	-- 회원번호
	@o_sp_rtn			int   OUTPUT
) 
AS
BEGIN
	SET @o_sp_rtn = -21
	
	--argument validate
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -21
		RETURN
	END
	BEGIN TRAN
	DELETE FROM GM_CHARACTER
	WHERE user_no = @i_user_no
	
	IF @@ERROR <> 0
	BEGIN
		SET @o_sp_rtn = -23
		ROLLBACK TRAN
		RETURN 
	END
	
	SET @o_sp_rtn = 0
	COMMIT TRAN
	
	RETURN 
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_WB_GM_CHARACTER_U    스크립트 날짜: 2005-10-15 오후 10:34:40 ******/
/******************************************************************************
   name   		: (SP)SP_WB_GM_CHARACTER_U
   description  : (admin-website) save character info (캐릭터 저장)
   reference  	: GM_RESULT, SP_GM_RESULT_C
   result   	: @sp_rtn
				-1 : argument error.
				-2 : update sql error.
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-03-31  CJH              1. create
 ******************************************************************************/
GO
CREATE  PROC [SP_WB_GM_CHARACTER_U]
(
	@i_user_no			varchar(20) ,	-- 회원번호
	@i_a_model_id		int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_a_headskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_a_bodyskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_b_model_id		int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_b_headskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@i_b_bodyskin_id	int   		,	-- (-1)인 경우 UPDATE 안됨
	@o_sp_rtn			int   OUTPUT
) 
AS
DECLARE 
	@v_row_cnt			int			,
	@v_upt_time			datetime	,
	@v_in_sp_rtn		int 
BEGIN
	SET @o_sp_rtn = -21
	
	--argument validate
	IF Len(@i_user_no) < 1
	BEGIN
		SET @o_sp_rtn = -21
		RETURN
	END
	
	SELECT @v_upt_time = GetDate()
	
	SELECT 	@v_row_cnt = count(*)
	FROM 	GM_CHARACTER
	WHERE 	user_no = @i_user_no 
	
	BEGIN TRAN
	IF @v_row_cnt > 0 
	BEGIN
		--Execute UPDATE-SQL
		UPDATE  GM_CHARACTER SET 
				a_model_id 		= CASE @i_a_model_id 	WHEN -1 THEN a_model_id 	ELSE @i_a_model_id		END ,
				a_headskin_id	= CASE @i_a_headskin_id WHEN -1 THEN a_headskin_id 	ELSE @i_a_headskin_id	END ,
				a_bodyskin_id	= CASE @i_a_bodyskin_id WHEN -1 THEN a_bodyskin_id 	ELSE @i_a_bodyskin_id	END ,
				b_model_id 		= CASE @i_b_model_id 	WHEN -1 THEN b_model_id 	ELSE @i_b_model_id		END ,
				b_headskin_id	= CASE @i_b_headskin_id	WHEN -1 THEN b_model_id 	ELSE @i_b_headskin_id	END ,
				b_bodyskin_id	= CASE @i_b_bodyskin_id	WHEN -1 THEN b_model_id 	ELSE @i_b_bodyskin_id	END ,
				upt_time		= @v_upt_time
		WHERE 	user_no  = @i_user_no
		IF @@ERROR <> 0 OR @@RowCount < 1
		BEGIN
			SET @o_sp_rtn = -22
			ROLLBACK TRAN
			RETURN 
		END
	END
	ELSE
	BEGIN
		IF ( @i_a_model_id 	  < 0 OR @i_a_model_id 	  IS NULL )  SET @i_a_model_id 	  = 0
		IF ( @i_a_headskin_id < 0 OR @i_a_headskin_id IS NULL )  SET @i_a_headskin_id = 0
		IF ( @i_a_bodyskin_id < 0 OR @i_a_bodyskin_id IS NULL )  SET @i_a_bodyskin_id = 0
		IF ( @i_b_model_id 	  < 0 OR @i_b_model_id    IS NULL )  SET @i_b_model_id 	  = 0
		IF ( @i_b_headskin_id < 0 OR @i_b_headskin_id IS NULL )  SET @i_b_headskin_id = 0
		IF ( @i_b_bodyskin_id < 0 OR @i_b_bodyskin_id IS NULL )  SET @i_b_bodyskin_id = 0
		--Execute INSERT-SQL
		INSERT INTO	GM_CHARACTER
			(
				user_no			,
				a_model_id 		,
				a_headskin_id	,
				a_bodyskin_id	,
				b_model_id 		,
				b_headskin_id	,
				b_bodyskin_id	,
				ipt_time		,
				upt_time
			)
		VALUES	
			(
				@i_user_no		,
				@i_a_model_id	,
				@i_a_headskin_id,
				@i_a_bodyskin_id,
				@i_b_model_id	,
				@i_b_headskin_id,
				@i_b_bodyskin_id,
				getdate()		,
				getdate()
			)			
		IF @@ERROR <> 0 OR @@RowCount < 1
		BEGIN
			SET @o_sp_rtn = -23
			ROLLBACK TRAN
			RETURN 
		END
	END
	
	SET @o_sp_rtn = 0
	COMMIT TRAN
	
	RETURN 
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_WB_MB_USR_C    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   name 		:	SP_WB_MB_USR_C
   description 	:	user-infomation create
   reference 	:	MB_USR, FN_ExistUserId, FN_ExistUserNick, 
					SP_CM_GetSeqNo_Day, SP_MB_USR_C
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> insert error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
 ******************************************************************************/
GO
CREATE   PROC [SP_WB_MB_USR_C]
(
	@i_user_id			nvarchar(40)			,
	@i_user_pwd			nvarchar(20)			,	
	@i_user_nick		nvarchar(40)			,	
	@i_user_sex			char(1)					,
	@i_user_type		char(1)					,	
	@i_login_flag		varchar(1)				,
	@i_ipt_ip_addr		varchar(15)				,	
	@o_user_no			varchar(20)		OUTPUT	,
	@o_sp_rtn			int				OUTPUT		
)
AS
DECLARE 
	@v_ipt_time		datetime	,
	@v_rowcnt		int			,
	@v_in_sp_rtn	int
BEGIN
	SET @o_sp_rtn = -1
	--argument validate
	IF	Len(@i_user_id	) < 1 OR 
		Len(@i_user_pwd	) < 1 --OR
		--Len(@i_user_nick) < 1 
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	IF dbo.FN_ExistUserId(@i_user_id) = 1
	BEGIN
		SET @o_sp_rtn = -2
		RETURN
	END
/*
	IF dbo.FN_ExistUserNick(@i_user_nick) = 1
	BEGIN
		SET @o_sp_rtn = -3
		RETURN
	END
*/
	SET @v_ipt_time = GetDate()
	EXEC SALOGDB.dbo.SP_CM_GetSeqNo_Day 'MB_USR', @v_ipt_time, 14, @o_user_no OUTPUT, @v_in_sp_rtn OUTPUT
	IF @v_in_sp_rtn <> 0 Or @@Error <> 0 Or @o_user_no IS NULL
	BEGIN
		SET @o_sp_rtn = -4
		RETURN
	END
	EXEC SP_MB_USR_C	@o_user_no		,
						@i_user_id		,
						@i_user_pwd		,
						@i_user_nick	,
						@i_user_sex		,
						@i_user_type	,
						@v_ipt_time		,
						@i_ipt_ip_addr	,
						@v_in_sp_rtn OUTPUT 
	IF @v_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -5
		RETURN 
	END
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_WB_MB_USR_D    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   name 		:	SP_WB_MB_USR_D
   description 	:	user-infomation delete.
   reference 	:	MB_USR, FN_ExistUserId, FN_ExistUserNick, 
					SP_CM_GetSeqNo_Day, SP_MB_USR_C
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> insert error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
 ******************************************************************************/
GO
CREATE  PROC [SP_WB_MB_USR_D]
(	
	@i_user_no			varchar(20)				,
	@o_sp_rtn			int				OUTPUT		
)
AS
DECLARE 
	@v_in_sp_rtn	int
BEGIN
	SET @o_sp_rtn = -1
	--argument validate
	IF	Len(@i_user_no	) < 1 
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
	--캐릭정보 삭제
	EXEC SP_WB_GM_CHARACTER_D	@i_user_no		,
								@v_in_sp_rtn OUTPUT	
	IF @v_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -2
		RETURN 
	END
	--전적 삭제
	EXEC SP_GM_RESULT_D		@i_user_no		,
							@v_in_sp_rtn OUTPUT	
	IF @v_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -3
		RETURN 
	END
	--계정정보 삭제
	EXEC SP_MB_USR_D		@i_user_no		,
							@v_in_sp_rtn OUTPUT 
	IF @v_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -5
		RETURN 
	END
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체: 저장 프로시저 dbo.SP_WB_MB_USR_U    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   name 		:	SP_WB_MB_USR_U
   description 	:	user-infomation upate
   reference 	:	MB_USR, FN_ExistUserNick, SP_MB_USR_U
   result 		:	@o_sp_rtn
					0  -> success
					-1 -> insert error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
 ******************************************************************************/
GO
CREATE    PROC [SP_WB_MB_USR_U]
(
	@i_user_no			varchar(14)				,
	@i_user_pwd			nvarchar(20)			,
	@i_user_nick		nvarchar(40)			,
	@i_user_sex			char(1)					,
	@i_user_type		char(1)					,
	@i_login_flag		char(1)					,
	@o_sp_rtn			int				OUTPUT	
)
AS
DECLARE 
	@v_rowcnt		int			,
	@v_in_sp_rtn	int
BEGIN
	SET @o_sp_rtn = -1
	--argument validate
	IF	Len(@i_user_no	) < 1 OR 
		Len(@i_user_pwd	) < 1 
	BEGIN
		SET @o_sp_rtn = -1
		RETURN
	END
/*
	IF dbo.FN_ExistUserNick(@i_user_nick) = 1
	BEGIN
		SET @o_sp_rtn = -3
		RETURN
	END
*/
	EXEC SP_MB_USR_U	@i_user_no		,
						@i_user_pwd		,
						@i_user_nick	,
						@i_user_sex		,
						@i_user_type	,
						@i_login_flag	,
						@v_in_sp_rtn OUTPUT 
	IF @v_in_sp_rtn <> 0 
	BEGIN
		SET @o_sp_rtn = -5
		RETURN 
	END
	SET @o_sp_rtn = 0
	RETURN
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체:  사용자 정의 함수 dbo.FN_ExistRestWord    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/

/******************************************************************************
   이  름 : FN_ExistRestWord
   설  명 : 금지단어 목록에 존재하는지를 검사한다.
   반환값 : 1:존재, 0:존재않함.
   예  제 : select dbo.FN_ExistRestWord('게임하이ㅋㅋ')    ---//반환값 : 1
   관련객체: (TB)C_RESTWORD
   수정내역:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2004-11-30  최지환           1. 초기생성
   1.1        2005-04-15  최지환           1. 포함단어 허용여부 검사 루틴 축.
 ******************************************************************************/
GO
CREATE   Function [FN_ExistRestWord](
	@i_str_val	varchar(100)				--검사 대상단어
) RETURNS int
AS
BEGIN
	DECLARE @v_row_cnt	int
	SELECT	@i_str_val 	= IsNull(@i_str_val, '')
	IF LEN(@i_str_val) > 0
	BEGIN
		SELECT	@v_row_cnt = 0
		SELECT 	TOP 1
				@v_row_cnt 	= 1
		FROM 	CM_RESTWORD WITH(NOLOCK)
		WHERE 	str_word = REPLACE(@i_str_val, ' ', '')

		IF @v_row_cnt = 0 
		BEGIN	
			SELECT 	TOP 1
					@v_row_cnt 	= 1
			FROM 	CM_RESTWORD WITH(NOLOCK)
			WHERE 	str_word LIKE REPLACE('%' + @i_str_val + '%', ' ', '')
			AND		include_tag = 'N'	--포함문자 허용안하는 대상으로 검사.
		END

		IF @v_row_cnt = 0 
		BEGIN	
			SELECT 	TOP 1
					@v_row_cnt 	= 1
			FROM 	CM_RESTWORD WITH(NOLOCK)
			WHERE 	 REPLACE(@i_str_val, ' ', '') LIKE '%' + str_word + '%'
			AND		include_tag = 'N'	--포함문자 허용안하는 대상으로 검사.
		END
	END
	RETURN IsNull(@v_row_cnt, 0)
END





GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_ExistUserId    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   name 		:	FN_ExistUserId
   description 	:	exist user_id
   reference 	:	MB_USR
   return 		:	0 : non exist
					1 : exist
					-1: argument error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
 ******************************************************************************/
GO
CREATE  Function [FN_ExistUserId](
	@i_user_id	nvarchar(50)
) RETURNS INT
AS
BEGIN
	DECLARE @v_rtn int
	SET @v_rtn = -1
	IF @i_user_id IS NOT NULL BEGIN
		SET @v_rtn = 0
		IF EXISTS(SELECT	user_no
					FROM	MB_USR WITH(NOLOCK)
					WHERE	user_id = @i_user_id )
		BEGIN
			SET @v_rtn = 1
		END
	END
	RETURN @v_rtn
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_ExistUserNick    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   name 		:	FN_ExistUserNick
   description 	:	exist user_nick
   reference 	:	MB_USR
   return 		:	0 : non exist
					1 : exist
					-1: argument error
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2005-01-18  CJH              1. create
 ******************************************************************************/
GO
CREATE Function [FN_ExistUserNick](
	@i_user_nick	nvarchar(50)
) RETURNS INT
AS
BEGIN
	DECLARE @v_rtn int
	SET @v_rtn = -1
	IF @i_user_nick IS NOT NULL BEGIN
		SET @v_rtn = 0
		IF EXISTS(SELECT	user_no
					FROM	MB_USR WITH(NOLOCK)
					WHERE	user_nick = @i_user_nick )
		BEGIN
			SET @v_rtn = 1
		END
	END
	RETURN @v_rtn
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_GetAutoNo    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   이  름 : FN_GetAutoNo
   설  명 : 숫자를 원하는만큼의 문자열로 반환하다.
   반환값 : 
   예  제 : FN_GetAutoNo(1234,8)	---//반환값 : 00001234
   수정내역:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2004-11-26  채성영           1. 초기생성
 ******************************************************************************/
GO
CREATE  FUNCTION [FN_GetAutoNo]( 
	@i_seq_no 		numeric		,
	@i_ncount 		tinyint
)
RETURNS varchar(30)
AS
BEGIN
	DECLARE @v_ipt_value varchar(30)
	SELECT @v_ipt_value = REPLACE(STR(@i_seq_no,@i_ncount),' ','0')
	RETURN @v_ipt_value
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_GetLevelName    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/

/******************************************************************************
   name 		:	(FN)dbo.FN_GetLevelName
   description 	:	레벨 리턴
   reference 	:	GM_LEVEL
   result 		:	@o_result
					계급 -> 정상
					'에러! @v_result IS NULL' -> 0 Row(s) Affected
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-05-31  박정식			1. create
 ******************************************************************************/
GO
CREATE  FUNCTION [FN_GetLevelName]
(
	@i_user_exp		INT				,
	@i_top_ratio	NUMERIC(7, 2)	
)
RETURNS NVARCHAR(20)
AS
BEGIN

	DECLARE	@o_result		NVARCHAR(20)
	DECLARE	@v_top_ratio	NUMERIC(7, 2)
	DECLARE @v_seq_no		INT
	DECLARE @v_count		INT
	
	SELECT	@v_seq_no = seq_no		,
			@o_result = level_name	, 
			@v_top_ratio = top_ratio
	FROM	GM_LEVEL	
	WHERE	from_exp <= @i_user_exp
			AND	to_exp > @i_user_exp

	IF @o_result IS NULL BEGIN
		SELECT	@o_result = NULL
		RETURN @o_result
	END

	IF @v_top_ratio <> .00 AND @i_top_ratio <> .00 BEGIN
		IF @v_top_ratio < 1.00 BEGIN
			IF @i_top_ratio > @v_top_ratio BEGIN
				SELECT	@o_result = level_name
				FROM	GM_LEVEL
				WHERE	seq_no = @v_seq_no - 1
			END
		END
		ELSE BEGIN
			SELECT	@v_count = COUNT(user_no)
			FROM	GM_RESULT
			WHERE	user_exp > @i_user_exp

			IF @v_count < @v_top_ratio BEGIN
				SELECT	@o_result = level_name
				FROM	GM_LEVEL
				WHERE	seq_no = @v_seq_no - 1
			END
		END
	END

	/*
		재귀호출 구현!!!
	*/

	RETURN @o_result

END	




GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_GetLevelNo    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/



/******************************************************************************
   name 		:	(FN)dbo.FN_GetLevelNo
   description 	:	레벨 No 리턴
   reference 	:	GM_LEVEL
   result 		:	@o_result
					계급 -> 정상
					'에러! @v_result IS NULL' -> 0 Row(s) Affected
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-06-15  박정식			1. create
 ******************************************************************************/
GO
CREATE   FUNCTION [FN_GetLevelNo]
(
	@i_user_exp		INT				,
	@i_top_ratio	NUMERIC(7, 2)	
)
RETURNS INT
AS
BEGIN

	DECLARE	@o_result		NVARCHAR(20)
	DECLARE	@v_top_ratio	NUMERIC(7, 2)
	DECLARE @v_seq_no		INT
	DECLARE @v_count		INT
	
	SELECT	@v_seq_no = seq_no		,
			@o_result = seq_no	, 
			@v_top_ratio = top_ratio
	FROM	GM_LEVEL	
	WHERE	from_exp <= @i_user_exp
			AND	to_exp > @i_user_exp

	IF @o_result IS NULL BEGIN
		SELECT	@o_result = NULL
		RETURN @o_result
	END

	IF @v_top_ratio <> .00 AND @i_top_ratio <> .00 BEGIN
		IF @v_top_ratio < 1.00 BEGIN
			IF @i_top_ratio > @v_top_ratio BEGIN
				SELECT	@o_result = seq_no	
				FROM	GM_LEVEL
				WHERE	seq_no = @v_seq_no - 1
			END
		END
		ELSE BEGIN
			SELECT	@v_count = COUNT(user_no)
			FROM	GM_RESULT
			WHERE	user_exp > @i_user_exp

			IF @v_count < @v_top_ratio BEGIN
				SELECT	@o_result = seq_no	
				FROM	GM_LEVEL
				WHERE	seq_no = @v_seq_no - 1
			END
		END
	END

	/*
		재귀호출 구현!!!
	*/

	RETURN @o_result

END	






GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_GetSortNm    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   이  름 : FN_GetSortNm
   설  명 : 기본코드_항목에서 항목코드에 대한 항목명을 반환한다.
   반환값 : CM_BCD_ITEM.sort_nm    varchar(20)
   예  제 : SELECT dbo.FN_GetSortNm('CM_BCD', '001', 'CM')
   수정내역:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2004-11-23  최지환           1. 초기생성
 ******************************************************************************/
GO
CREATE    Function [FN_GetSortNm](
	@i_bcd_id	varchar(20) ,	--기본코드ID
	@i_bcd_no	varchar(3)  ,	--일련번호
	@i_sort_cd	varchar(20)		--분류코드
) RETURNS varchar(20) 
AS
BEGIN
	DECLARE @v_sort_nm varchar(20)
	IF @i_sort_cd IS NOT NULL BEGIN
		SELECT 	TOP 1
				@v_sort_nm = sort_nm
		FROM	CM_BCD_ITEM
		WHERE	bcd_id	= @i_bcd_id
		AND		bcd_no  = @i_bcd_no
		AND		sort_cd = @i_sort_cd
	END
	RETURN ISNULL(@v_sort_nm, '')
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체:  사용자 정의 함수 dbo.FN_GetSplitText    스크립트 날짜: 2005-10-15 오후 10:36:52 ******/

/******************************************************************************
	이  름 : FN_GetSplitText
	설  명 : 주어진 문자열에서 해당 value를 추출한다.
	반환값 : 
	예  제 : 
	수정내역:
		Ver		Date		Author	Description
		----	----------	------  ------------------------------------------
		1.0		2005-07-01	박정식	1. 초기생성
******************************************************************************/
GO
CREATE  FUNCTION [FN_GetSplitText]
(
	@i_string		VARCHAR(600)	,
	@i_key			VARCHAR(10)		,
	@i_splitter		VARCHAR(5)		,
	@i_default		VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN
	DECLARE @o_result 		VARCHAR(100)
	DECLARE @v_start_pos	INT
	DECLARE @v_tmp_str		VARCHAR(600)
	DECLARE @v_length		INT

	SELECT @i_string = @i_string + @i_splitter
	SELECT @v_start_pos = CHARINDEX(@i_key, @i_string) + LEN(@i_key) + 1
	SELECT @v_tmp_str = SUBSTRING(@i_string, @v_start_pos, 600)
	SELECT @v_length = CHARINDEX(@i_splitter, @v_tmp_str) - 1
	
	IF CHARINDEX(@i_key, @i_string) = 0 
		SELECT @o_result = @i_default
	ELSE
		SELECT @o_result = SUBSTRING(@i_string, @v_start_pos, @v_length)

	RETURN @o_result
END





GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체:  사용자 정의 함수 dbo.FN_GetUserCount    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/

/******************************************************************************
	이  름 : FN_GetUserCount
	설  명 : 전체 유저의 카운트를 리턴한다.
	반환값 : 
	예  제 : 
	수정내역:
		Ver		Date		Author	Description
		----	----------	------  ------------------------------------------
		1.0		2005-07-04	박정식	1. 초기생성
******************************************************************************/
GO
CREATE  FUNCTION [FN_GetUserCount]()
RETURNS INT
AS
BEGIN

	DECLARE @o_result INT

	SELECT	@o_result = COUNT(*)
	FROM	GM_RESULT WITH(NOLOCK)

	RETURN @o_result

END



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체:  사용자 정의 함수 dbo.FN_GetUserExp    스크립트 날짜: 2005-10-15 오후 10:36:52 ******/
/******************************************************************************
   name 		:	(FN)dbo.FN_GetUserExp
   description 	:	해당 날짜에 경험치를 리턴
   reference 	:	GM_MONEY_LOG
   result 		:	@o_result
					경험치 -> 정상
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-06-09  박정식			1. create
 ******************************************************************************/
GO
CREATE   FUNCTION [FN_GetUserExp]
(
	@i_user_no		VARCHAR(14)		,
	@i_date			CHAR(8)
)
RETURNS INT
AS
BEGIN

	DECLARE	@o_result	INT
	
	SELECT	@o_result = user_exp
	FROM	GM_MONEY_LOG
	WHERE	user_no = @i_user_no
			AND seq_no = @i_date

	IF @o_result IS NULL 
		SELECT	@o_result = 0

	RETURN @o_result

END	





GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER OFF

/****** 개체:  사용자 정의 함수 dbo.FN_GetUserMoney    스크립트 날짜: 2005-10-15 오후 10:36:52 ******/
/******************************************************************************
   name 		:	(FN)dbo.FN_GetUserMoney
   description 	:	해당 날짜에 머니를 리턴
   reference 	:	GM_MONEY_LOG
   result 		:	@o_result
					머니 -> 정상
   Ver        Date        Author           	Description
   ---------  ----------  ---------------  	------------------------------------
   1.0        2005-05-31  박정식			1. create
 ******************************************************************************/
GO
CREATE   FUNCTION [FN_GetUserMoney]
(
	@i_user_no		VARCHAR(14)		,
	@i_date			CHAR(8)
)
RETURNS INT
AS
BEGIN

	DECLARE	@o_result	INT
	
	SELECT	@o_result = user_money
	FROM	GM_MONEY_LOG
	WHERE	user_no = @i_user_no
			AND seq_no = @i_date

	IF @o_result IS NULL 
		SELECT	@o_result = 0

	RETURN @o_result

END	



GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_IsBlank    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   이  름 : FN_IsBlank
   설  명 : @i_src_val 값이 Blank('') 나 NULL인 경우 @i_new_val를 반환한다.
   예  제 : select dbo.FN_IsBlank('', 'A')     ---//반환값 : A
			select dbo.FN_IsBlank('X', 'A')    ---//반환값 : X
   수정내역:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2004-11-28  최지환           1. 초기생성
 ******************************************************************************/
GO
CREATE  Function [FN_IsBlank](
	@i_src_val	varchar(255)	,	--원래값
	@i_new_val	varchar(255)		--새로운대입값
) RETURNS varchar(255)
AS
BEGIN
	DECLARE @i_rtn_val	varchar(255)
	SELECT @i_rtn_val = IsNull(@i_src_val, '')
	IF LEN(@i_rtn_val) < 1
	BEGIN
		RETURN @i_new_val
	END
	RETURN @i_src_val
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_ToStrDate    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   이  름 : FN_ToStrDate
   설  명 : 시간이 포함된 일자를 입력하면 일자만 반환한다.
   반환값 : 'YYYY-MM-DD'형식의 Varchar
   예  제 : select FN_ToStrDate(getdate())    ---//반환값 : '2004-10-10'
   수정내역:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2004-11-22  최지환           1. 초기생성
 ******************************************************************************/
GO
CREATE  Function [FN_ToStrDate](
	@i_date datetime 	--일자.
) RETURNS varchar(10) 
AS
BEGIN
	RETURN CONVERT(VARCHAR(10), @i_date, 120)
END


GO
SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

/****** 개체:  사용자 정의 함수 dbo.FN_ToStrDate2    스크립트 날짜: 2005-10-15 오후 10:34:41 ******/
/******************************************************************************
   이  름 : FN_ToStrDate2
   설  명 : 시간이 포함된 일자를 입력하면 일자만 반환한다.
   반환값 : 'YYYYMMDD'형식의 Varchar
   예  제 : select FN_ToStrDate2(getdate())    ---//반환값 : '20041010'
   수정내역:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   1.0        2004-11-22  최지환           1. 초기생성
 ******************************************************************************/
GO
CREATE   Function [FN_ToStrDate2](
	@i_date		datetime 	--일자.
) RETURNS varchar(10) 
AS
BEGIN
	RETURN REPLACE(dbo.FN_ToStrDate(@i_date), '-', '')
END


GO
