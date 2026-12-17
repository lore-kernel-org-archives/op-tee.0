Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF94B606A31D
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 16:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hURSSU1g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hURSSU1g
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 4F45244F5D
	for <op-tee@archiver.kernel.org>; Thu, 17 Dec 2026 16:39:35 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hURSSU1g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hURSSU1g;
	dkim-atps=neutral
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012033.outbound.protection.outlook.com [52.101.66.33])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id B79DC50380
	for <op-tee@lists.trustedfirmware.org>; Thu, 17 Dec 2026 16:39:09 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=dqKY/48HNOEw7OoOdfL4t014MqzGagkZX4ovlpjFFoSKayDV2yyhQBOuC8sfi6Mz/XnDzwGGAH0WZ4dYt3BvrCrjrSzIwzRcCkPR5F+D9snyrBN447mUuEH7+PjByn4h0HyuRzc1ocjkDB2gcix7NVw/b0sYE3O2gclFI3cH21RxmHlEnWBOw5d550CPEha/e/ef+2rd9sCwGtbmb1U1JG7hyTTyQIkVwsstW1dyLToWJ7CxKyMijqhF3TTGjytB/8bjo5KA0wkbAtXlZEAKwBm8FSrr/VQgMRKxHC9D7AUrIPUNmk+LGVbYnSszWSJHssqbL3q7xZA0fNhsxUQHQA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuznsDhj30i31Q6IeWcHx16Cr0xO38MDsxRVdHzLJFU=;
 b=D5SJnumIjkB8toUtKhOAbZchf+kl8Po8iABiw6YV5UexhjJEbECUsLmRMEW1Y5dHRbDXICmV6VMCAoeSlauf6eNbxF0EE+Z9FPM5f4+Xq1tE1cFqcpQ/LkyOx/LM/oGTumkFVpSLV3ovdKIRgSKUBwb13Wb2I8slkI1Ef7V6lbQXGnlfEY1Aab85xCKxIlfVpavEx7vfVhzQ5qjPlB5VQG+Xb7NZLtD+RZWHyQPj7agN10ZfL7kvc7zGwHM+B9t9wcdNzz5IpJ6eXm+/vRyLpyrb1rR5o0qkcFJsgkv3m+IGLTAsq9cHbJSPAFWGtiPHuDfBGsuXTwwnwuMun4VJkQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.trustedfirmware.org
 smtp.mailfrom=arm.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=arm.com; dkim=pass (signature was verified) header.d=arm.com;
 arc=pass (0 oda=1 ltdi=1 spf=[1,1,smtp.mailfrom=arm.com]
 dkim=[1,1,header.d=arm.com] dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FuznsDhj30i31Q6IeWcHx16Cr0xO38MDsxRVdHzLJFU=;
 b=hURSSU1gUyTGJPJ7IN5UKZTGfwiXg78bF0gdNH2yP0iSl4q4ycXfp2Orn6XxILQ6dMqgQwJ8Lnk+yHkQynx1arYhHAIXlayDqOp1Kq8z+dMq1OUOQe/9a0qM+bNeeJFWllKBRnr1Z8mYXpQiMhQUAct1wAbz4SaS+KEfnhO+8Ho=
Received: from PA7P264CA0063.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2de::18)
 by GV1PR08MB8378.eurprd08.prod.outlook.com (2603:10a6:150:a7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 16:39:05 +0000
Received: from MAD0EPF000008C2.eurprd05.prod.outlook.com
 (2603:10a6:102:2de:cafe::43) by PA7P264CA0063.outlook.office365.com
 (2603:10a6:102:2de::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 16:39:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008C2.mail.protection.outlook.com (10.167.241.198) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 16:39:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lxa11znYneXuPF2e79e93wIs/E2zdMXm3KLafbjLS0+nL1o5hG3gBRvP9iAxy8eDRPxOcxLBs08vHkQeI+9P7k6/Kt/yQsDsSC3nU1Oop+oygcISUBgGauM3CNw1vdY49GFQ+KsoB5drUERJAY74wF9ukK7eSvqBd4VGm+umj259Ljg3WVoB+NIVU3DsB2Auco+IgXfqKOImn3Wo/3iAy58xm1GWgvHuPKxzc4PWB2ouSe42ttAARQtOKGVMUlkawBnY7uSgy0Bf5S0F6iburYFvTfvedm8wYnK0oY8T/tgfNQ6dgXs0MEpYQtuO9B//l9pXVgxE9PDB8g6zF5nRlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuznsDhj30i31Q6IeWcHx16Cr0xO38MDsxRVdHzLJFU=;
 b=IdUAA0h6kZcIYJMUdRPIxER5nfw/FK+Qos4txqKppPXUAszD5bgtLBjW33ipO6VnOCEklPGK25p5D3UseuxAOrj7+c5SgVfE2NwPNLP+z7plDt/d4J0zQ4G3/xyitlJoWvQePoJ66E6x2pf+VxCcylya4OoEoAH0DXAarK+Vr00QKuNS3qVYlGe/MMoysnVZwwNGvHuBhsQzIgTTEOYJF89y8r6wK0DY1qhj7As7gnHn+k0hp2HOiCiMBq6ZqeeNNd8h0cjLYo0Unp65x7TdAhjMhIxHjdckzpWj+k61Usm0VZTYvtmqDGXy+5UlC00iy8du1DOwcI4Unz1uPW29Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FuznsDhj30i31Q6IeWcHx16Cr0xO38MDsxRVdHzLJFU=;
 b=hURSSU1gUyTGJPJ7IN5UKZTGfwiXg78bF0gdNH2yP0iSl4q4ycXfp2Orn6XxILQ6dMqgQwJ8Lnk+yHkQynx1arYhHAIXlayDqOp1Kq8z+dMq1OUOQe/9a0qM+bNeeJFWllKBRnr1Z8mYXpQiMhQUAct1wAbz4SaS+KEfnhO+8Ho=
Received: from VI3PR08MB011133.eurprd08.prod.outlook.com
 (2603:10a6:800:378::15) by DBBPR08MB10410.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 16:38:31 +0000
Received: from VI3PR08MB011133.eurprd08.prod.outlook.com
 ([fe80::71e5:cea7:824:205d]) by VI3PR08MB011133.eurprd08.prod.outlook.com
 ([fe80::71e5:cea7:824:205d%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 16:38:31 +0000
From: Dan Handley <Dan.Handley@arm.com>
To: "op-tee@lists.trustedfirmware.org" <op-tee@lists.trustedfirmware.org>
Subject: Significant updates to the TF.org security incident handling process
Thread-Topic: Significant updates to the TF.org security incident handling
 process
Thread-Index: AQHdjkT1xr/XXW4vrECWAzsrGZ0QXA==
Date: Thu, 17 Dec 2026 16:38:31 +0000
Message-ID: 
 <VI3PR08MB0111332EDDC4A6F796F4CFF861FD5D2@VI3PR08MB011133.eurprd08.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-reactions: allow
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: 
	VI3PR08MB011133:EE_|DBBPR08MB10410:EE_|MAD0EPF000008C2:EE_|GV1PR08MB8378:EE_
client-request-id: a3d9e81c-9692-4acd-a814-0b7a4febc25e
request-id: 6b22d3c8-bb4b-432f-f447-08df5c5c2fc6
X-MS-Office365-Filtering-Correlation-Id: ffe6b244-c214-40d5-9a85-08df5c5c4386
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: 
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|8096899003|13003099007|38070700021|18002099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: 
 ym3LqWeEkETo7w9wTXsinxL0QHvqn757TQsWm1AmzuAWDfLoZ+0rEDO6IZU1OK1N4cVvvRnGSTaAeyHG3N0VVdDtnKNA/lWNrIFJ9MuMljwcQ3MO85B9uFQa2SeN7M5U5zVtCBVYvH7t2sJmnnC0iljEBu1mVJNgt4H2l2OVxrc/VKRu38IazjLbD5vVOMckdnEE+JZLUzogffl5AEKGaoM9bcHYt3T4jJm1wy5lhacCRd9XqAw0uY+7IiZqQWcCWIzyaCcCPDvzcCW6ux4NqN6/nOW+icJI/43AgP2o+MYIy5mv/kyC3OgYXd8WUt+RS96priqhnmD2TYjQ2Up+SizgrgDf316wQvfbV/EzXecAqB07cxUDp+LUqWpbVlLECOAg7udcayP83ulNGdh453dtaGFrmArNz7Bp4om2CbykD5b88J7OYxuCAG7kC/RTWTD4bTGMwLnCa/xqEazk7Vxwd3+hpK3xxtNPpSaA4eHJhKDw1F0Lh4/yPFNPHIk56hzj7xKkqAwnrp/3vtQKnEk/G6lfayyg36QP0wojLlToTWLY1LOvmyuo0sgY1MKrhTdnTazAY+qryy0ySl1asAfUvHYofl9sTb+ef8gWTV1PfJz9PlFg2w7WiM17tM+eEyTCbilDjAQnspFKAruIxKgKcx++a2VYTrolP2re5NUzb6OCFZyxbNTuzNiKN4iQTmsTuxu/wd4VSHEK2cbU1HnHN6d7wg2g9dBqu4krQe4=
X-Forefront-Antispam-Report-Untrusted: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(8096899003)(13003099007)(38070700021)(18002099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: 
 e5lc6NLCs0QWsDYnF3PiXM/LSu2YxVgKawFOik83+MtHrnL7V6ouGe5J03PwxKooCu4/S4Dby9y3AqYXdGpJXsVdIl2gwOFzQ7JQCDaFejBMaoR8nvQYb2ZUcmhOPvhw465NKHJTZSPWkLwGJrLqOGi1gCcoqFwixz17O05GR4saFmUCUcqH/cSbslmQn8AGBVlIHV3gPPa+IsmPm6PMNPDTD8W76IbFkVbxSM/HWQjW6QcfvERS8Mu7A2XzGkVXJmqSWMrFe9nOJT5h7ArJgpEjOMRlsOgp60K2mMpihrSANzZVAKaRVJXgwhPbiK/ixJ5soPwiO7q1C7oWmeJUWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB10410
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: 
 MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 
	6b22d3c8-bb4b-432f-f447-08df5c5c2fc6
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|82310400026|35042699022|1800799024|23010399003|376014|36860700016|14060799003|18002099003|56012099006|11063799006|10067099003|8096899003|261028144727099003|13003099007|261009223027099003|261026140227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 
	fpCziNOLc/rJkZrg42bwlsG+m9wiKCWLwQYFwVTheWgcTwYQ+TRu0/Q9viw0yAocOat7w84CrYv3IFB9pUQ6eoy9dVZhDhhGnHxNK0FsYmmdUG+k9/BVf5BsbzmHOhH3INN63Re0piHHO+zhrgmir4Jdm4fHKox7iSfP9y/Va7fd86ZX81g1OQ0Kx7Ww6W+sYpEfTV67PVC/Jw3amNGkmVwR/UpvQ209VdyjBUZ32Z5lJiRingWeGdKPvWH4G/MsZaltEHEQACAsr+eVWwu6tJewrqiXBcQdy7M/VcYELHbzartONaL6YZtiNzc4AjpdKecVuBbdtdG0mICUutHrtf2oP0ALWEp5xE7SDwwyR2FDd6a5zqXNnd7pSVJsenhx+UDZB2kSUnLMI4UcNe4BPtsQE9pfF1UnVOLIakSIcT0tHXFcIPSzR6GFuGQAw17AIwYcmyc54nzRKwuJWr50DEODH6Dr6B1+dzqYo/cS2P9ic+AoaaGjxrtZyUtT9y81SzH8bqbdNtMgXubaPfx1AtUabztYIbDKhTEIn2nQuOIspXO9sdYkF1mmTR/Dv5HGItDni5laT0Lin55OwFW1fdtYN87GG3+4pUtIfx86nzdZxoyFFdaU1xP4ARijrWXipOJC7SWbaftK7JZDdYj3yrjemAudeGX5JKrUpfLvAhhxxJMjCD82i1RFf6+e44IlHUYb+1R1rKGjK1QuAWrKxA==
X-Forefront-Antispam-Report: 
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(35042699022)(1800799024)(23010399003)(376014)(36860700016)(14060799003)(18002099003)(56012099006)(11063799006)(10067099003)(8096899003)(261028144727099003)(13003099007)(261009223027099003)(261026140227099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	aB6g0tviXtEt/8ODy3XsCYBjVrhnaDu5KPhnvEMlsgL6NEzOtfrp9NNg2g81092/zsI+9TPRl4BBdL1HBO547Rv6odY6G+/+VH7GnKn9PaYOeagcnZKH3pnyn0NWbClxJs76cewqOboiz8MwTOJk2h8eDOqACvnz3esUDdO5az3QU+G2YAWizyPmqoIiR8Ycwl9981iA5KFXtgLIR/QN/Jv9UsVSqYLJx/RUDIXrjTsTxUtMEOYh/f5oTnjXnpArcYXJjOEy9l/Kt8c6B4TwVB22pNqfFqKOzeo+dqlV4l6JXyvWg10iH2b0+b/rZ8g6R2Gs2Zc+s3Bj5Ob07AI7KYkyskWXcDg5PTgfEwAcmKLWF3WE9v9sWM5+/u86HL21lsxWZXuqRH830kN9ZGiGu0bclrzkain4CxA+udQKrXDaoyYxgiLURpI0ZT7YGogm
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:39:04.8802
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ffe6b244-c214-40d5-9a85-08df5c5c4386
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB8378
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.94 / 15.00];
	BAYES_HAM(-2.94)[99.76%];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=2];
	DMARC_POLICY_ALLOW(-0.50)[arm.com,none];
	R_DKIM_ALLOW(-0.20)[arm.com:s=selector1];
	R_SPF_ALLOW(-0.20)[+ip4:52.100.0.0/15];
	MIME_GOOD(-0.10)[multipart/alternative,text/plain];
	RWL_MAILSPIKE_POSSIBLE(0.00)[52.101.66.33:from];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:8075, ipnet:52.96.0.0/12, country:US];
	RCPT_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+,1:+,2:~];
	NEURAL_HAM(-0.00)[-1.000];
	DNSWL_BLOCKED(0.00)[2603:10a6:102:2de::18:received,52.101.66.33:from];
	ALIAS_RESOLVED(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[arm.com:dkim];
	TO_DN_EQ_ADDR_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_FIVE(0.00)[5];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[arm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: B79DC50380
X-Spamd-Bar: ----
Message-ID-Hash: CG56IVMGJMS4TGNMB2XZ4VWFMETK6CUS
X-Message-ID-Hash: CG56IVMGJMS4TGNMB2XZ4VWFMETK6CUS
X-MailFrom: Dan.Handley@arm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"
X-Content-Filtered-By: Mailman/MimeDel 3.3.5
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/Z3F3YAA2ZWPV4TUDJEUX544NO4ROYO3E/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all

I'd just like to make you aware a PR with some significant updates to the TF.org security incident handling process to make it more manageable for security teams:
https://github.com/TrustedFirmware/tf_docs/pull/14

This will be of especial interest to Trusted Stakeholders. I will look to merge this early in the New Year if there are no major concerns.

Regards

Dan.



