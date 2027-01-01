Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5D606A31F
	for <op-tee@archiver.kernel.org>; Fri,  1 Jan 2027 13:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=kIgjAymH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=kIgjAymH
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 301E650383
	for <op-tee@archiver.kernel.org>; Fri,  1 Jan 2027 13:37:44 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=fail reason="signature verification failed" (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=kIgjAymH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=kIgjAymH;
	dkim-atps=neutral
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010002.outbound.protection.outlook.com [52.101.69.2])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 2308C4500A
	for <op-tee@lists.trustedfirmware.org>; Fri,  1 Jan 2027 13:37:39 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=OUTM2dRAu+vzCQ1S4Cdp0cbT9LQbWAthStXQyCs1/iLrCN2JKdeM7gyBpRa7TdzbzACtGdUqfoC9nbpupynuWfqxQUwi9BHQUm1lI7PA/hj+RFNRK0h5IWhziS815/XRg9UjmquwJzYrgQuE75jwtDeY/rS70onz50poPVBaaovV7fHvhoS7uKUEpGsVqUM+QlgsywEtkKhBBDt+UthWsfyWU7wCOnKb7C0C+YVP4c0spgtZC13oe/mdsSrXlWLRYWOsWZ0rHaVL8kKs8lAaW7DOLnUB64ymINRYIHn8vqndwNKlU/7gg7n92VoY+qonm3axFAzWkLpnsMwe1nWJNg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVmm3TmSQWMJBYPSF8awiZWYspIpZxIORtrJcGRa1Eo=;
 b=PxaCh0ZjdTvDVhyBs7xgP4r8MZ3N4osL6UfART1WL+gTAcoXrP8vWIKEEkSDeNu1IVRVXbWj7tv/j6KV2rHxqV0ghlELiB8BO9NRVGcKcFu4c1mObf6aN9pqhfgHTCJRMjHkBVuPB6QpbaJs8iO+2VDPllnuRnFD7xR9X28QuWZiUH7FEunIkJsDrTAvOedaVyFtESW2EGS668q35rwWeQ31pDfYFrdlbwK52Qxz8QyXvYvhSgI32bxGD9hTAx7XX0p4qPX2o74g+yPwXroHXp9NJ5Qukfle3gFH7Yb3pBw325ZFHjd+KVlYCG4uYnpOCDW4i5gY5BZWumfAqfLGIQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.trustedfirmware.org
 smtp.mailfrom=arm.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=arm.com; dkim=pass (signature was verified) header.d=arm.com;
 arc=pass (0 oda=1 ltdi=1 spf=[1,1,smtp.mailfrom=arm.com]
 dkim=[1,1,header.d=arm.com] dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pVmm3TmSQWMJBYPSF8awiZWYspIpZxIORtrJcGRa1Eo=;
 b=kIgjAymHi050AQ8NyAvXmyksr7h3Z1VSm2j316BgEEp9Kn45iUjr4WEN8qC+Z7S1wCwYnZ/ebYBuvbw+xbW3TmcSeZVH3/wN3SZ44i6axtZrJZDCcDI86Y5dAWzjY5g5CrMK5wA+9MvskhDPKkUNY/7/k3viMx2SFxYI16o93+E=
Received: from DU7PR01CA0022.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::10) by DB9PR08MB9609.eurprd08.prod.outlook.com
 (2603:10a6:10:456::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 13:37:33 +0000
Received: from MAD0EPF000008BB.eurprd04.prod.outlook.com
 (2603:10a6:10:50f:cafe::4c) by DU7PR01CA0022.outlook.office365.com
 (2603:10a6:10:50f::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Fri, 1
 Jan 2027 13:37:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008BB.mail.protection.outlook.com (10.167.241.170) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.2
 via Frontend Transport; Fri, 1 Jan 2027 13:37:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ooy0xN9zm+R2GzZcAhHNNGQ32znLVheGQgCgh4yC0crNn+2RVugQE6wjdH3IlYwLpxwhGZjWKpsuQ2o58zKLojxP2zDet5dlO2MGqVGZwpY/LvVMuvtfiEZyPJPHf5gRHUN91R4gYh5wyaOUVRncahfFbOZJ3o6xuH2wCvRZgy/oYV5K68+lHBApCIgW1dFgM68ItuqXcVI2gffohCDbmK7Bf0vUvyZXQZb+x6WuCOezrC0e5KEakJSxAmz4aeqmFdJG8GiSZNWNuTRtuWgaC9IfGrq2b/PY0gl5c0EKIj/IrYOIB3gRWEwaMUah/IyEYdIeYTfK4PHQcQod0MxGPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVmm3TmSQWMJBYPSF8awiZWYspIpZxIORtrJcGRa1Eo=;
 b=pCQeQn1R4EyI3ytL8E07Ac5HyMspRNGqSdFp1Qn0Q+/J9Mz6HYbLqSsvwOi48+/vb2JlobncQTUbMRxVT9tl9FlZhMjvq9FptaTH7/9lLe2DVEkzvBQq3suzrDoP9MT6uZp2tbLIcqKjY/yAObUiQw1Tb/HnpFwPif1zAv6KkzzRqLN/F2f4ffT+491NAtMqwRuUsJ308Mh6GrE4iZ4w0rUmYv0jRuqaEfF0A6JS7SC1FZpvKkUof3R07fHjp1ma+Wrt2Yl5ux8NaiiejuDEcKaSqrrpJTNz6IjZRPYvWnUtpYio7zPuDEoDSgKBSiL4aiSe6jv9RsXiXyFeI7T29A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pVmm3TmSQWMJBYPSF8awiZWYspIpZxIORtrJcGRa1Eo=;
 b=kIgjAymHi050AQ8NyAvXmyksr7h3Z1VSm2j316BgEEp9Kn45iUjr4WEN8qC+Z7S1wCwYnZ/ebYBuvbw+xbW3TmcSeZVH3/wN3SZ44i6axtZrJZDCcDI86Y5dAWzjY5g5CrMK5wA+9MvskhDPKkUNY/7/k3viMx2SFxYI16o93+E=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AMDPR08MB11409.eurprd08.prod.outlook.com with HTTP
 via P2P; Fri, 1 Jan 2027 13:36:55 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Fri, 1 Jan 2027
 13:36:55 +0000
Message-ID: <1ce89d88-811a-4ada-b64d-15b7f8a66011@arm.com>
Date: Fri, 1 Jan 2027 14:35:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Preparing for OP-TEE 4.12.0
From: Jerome Forissier <jerome.forissier@arm.com>
To: op-tee@lists.trustedfirmware.org
References: <171a2384-8a4b-4be1-b918-acf762184415@arm.com>
Content-Language: en-US
In-Reply-To: <171a2384-8a4b-4be1-b918-acf762184415@arm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-ClientProxiedBy: LO4P265CA0279.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37a::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: 
	AM0PR08MB11733:EE_|AMDPR08MB11409:EE_|MAD0EPF000008BB:EE_|DB9PR08MB9609:EE_
client-request-id: 48c0efa0-13d7-4630-aba5-ceb18cb886fe
request-id: 39309ce5-9b95-44f2-e529-08df680c4cd4
X-MS-Office365-Filtering-Correlation-Id: 4eec538e-6435-41c9-cfcb-08df680c6375
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: 
 BCL:0;ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|7416014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: 
 9cAzq1YOhxKjGLXqprwvfjMxBJbPUjYcVu6T64aLT5Gv84o+/Tv8lUtFC0QLbZsxVIBq8TSWHnHLcvf0gyPIZ63XjhyqRH2eM9dqZgOjXcD2krfoFqaiD8Yx+AUN5/fpUzCcJFTm/BGdN9j64SPCmKW4TimE6na5GCt3PBkI2M2q7sxLwGHIbQY9sMhHtucuN1Mksai/I/bl5nT+l6U2XPaxdeEXKKaS/uE3kaHy299OBNl/dJ837/Te8wrWIG+b/He/72/uMBWmBCIUoWLoIVaTcoI5XY8cQOtk546fLxwCOjYbCKHq5QCsTOi3m/W5MR9xhf8Q4Wu9mIYzIXoTphljVEJsxnQb2Hfyy6l7+QSGV8Du3KhVav6FlNP+4YIrWGI+DRsjhiniiK5xKaTQQVmQQvnXo8lTzZ1SsXvArb7I+3Sp/3U4XhIwNKYyimBbOlnGhhZb2cVdHR8WdDNrPJPvyUt7VRJXaCjiCWIZLct49vKF8D3Fyg8EIars5iZmNpitoLRvEevxUa+fRAa3Wo8v1S3l/IvlsG69xd9/Q14K81cKMwp4+epZF+kwWfL+bgO1JMLT+lzVxbM/5dlqD+yRxPuxzH1BoxAWPAvlmn0=
X-Forefront-Antispam-Report-Untrusted: 
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(7416014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked: 
 gi6dn0FynKhm2ToGdiP1sNs0Aa6wlZT5lVtPJpGi3m1v9fnO25zd1l9P/qfdGqC203ny4DZV6qgHw7tm3jNiTdbYI4ayyXEnFHyu+GZfTwOXpk/DjzhJYVnD77yYhY/O2QGIy2IIgZ7gDXZ4BwTVrSe8WxvTIyJvQOwxCQnXquHYRukPZiQyvuST9ORJ9NhCuVh6z4vqPWHfj946TFb666a8UvA03nJI0Pm93dm56uC70qBZAGNsfwoteqgx07zM0PuaiU1vhgUYmOnX8KBBtqkuaEVUF7qIyZP5duVNANkpzLi+XZwgsUNVsnqSIEzdsFuhqLwBVX12MK1TACrcqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR08MB11409
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: 
 MAD0EPF000008BB.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 
	39309ce5-9b95-44f2-e529-08df680c4cd4
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|36860700016|35042699022|14060799003|261223233116899003|82310400026|22082099003|18002099003|10067099003|261026121527099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: 
	iQWxd7NXhgb/56++SedaBjqPF6cfIygag4lsBnIwl1LqT17mWLDCseBTcdaz1reE3nrVZdBfe/ScfQey0r62LCJRfjhYNg9hOPgCibMmmYRP2oxo3KF35VtJOwZo32nIt66LSFezZh3qguSdVrec3DAWkmSJuCQITnL45SRn+zHZqz9yBx9DTghkULHRvyQ22+OL7AoiadhMbaqK9rbdre2ISQOdaLVoanmZcjkzfe1ewkvrJcjawOGk1rvLSDat7RPrXXAkWNtLJg2P0HEzmbFbqTP6bX31wUySUTtxMWPFfYn+QjZ5IV1rUwXL3c6/JswhdE1SfFESdarD/EGBkOZjAj65wL4lWLLPwCM/hZLnfh6poVgrFx6llXfjNTK/HfwhDDfmb/PpaymB2cgtLEq5yR3FdYILNZUKEts1U45baFZ06JJLYBigCT/hgiydSpLino/I9KcYZHK8msFtVZJ5VUo/gNDgcGf9BSOUrsEE9wd1zY7DGTK8Nc9u4GATndMV5heEauAHKu7uyRvrYDyUnhNufQiOhkerLoxAYZgb2maM4a1B/Ic+ac4p0YsbYP4FDoJ2K61vCH4QLgoXe4+KlzR+4mIf4cJqpCw3rtT59ER3Bupor9q4hcZ1x3cZJJsrssctc3IrwN0JwgPkTQ==
X-Forefront-Antispam-Report: 
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(36860700016)(35042699022)(14060799003)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	YABvBPCh/2OlApABqEDEPzdmYBwPq6l9OPjUYgC4ye+5ci028NrTL0SX5RYvMbLgf5y5kn9vXix/AAJTe7QkbaiXjelcFmvyLeKoQHX54bOFpxLbc1+JZkmU+AYKhMQTNRx0TEr7P5ftKmgaIArGIznjKo6Jno/RY+2D2SJAgCygHM/WWujCZDRLeW0upiZmFDtXRNq8eBXkWxLlaVkE9vD1p0JzH14+3AXrmzEnyCBA90fMCJhU6lU+C9ZY2qQVvtd+638kytKz1QbVrJ1bZUNWUj4dtf+v9G7jwXge+qaqPVsPS0Bxzf8sQ6VzUabARE7c34mVOcHS0D4qPJmuhG2LK/lMIbgGgficYR7wxdlrhYLPKVc0WqfY9HYx7/khuZ6A5Y4Ef/PQ0NfNWuoUoNfHg/+aP8NBWBoBcwkiyOG3WaQWkEivUZ3zLCORQLeT
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 13:37:32.6135
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4eec538e-6435-41c9-cfcb-08df680c6375
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	MAD0EPF000008BB.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB9609
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.98 / 15.00];
	BAYES_HAM(-2.98)[99.91%];
	DWL_DNSWL_LOW(-1.00)[arm.com:dkim];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=2];
	DMARC_POLICY_ALLOW(-0.50)[arm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:52.100.0.0/15];
	R_DKIM_ALLOW(-0.20)[arm.com:s=selector1];
	MIME_GOOD(-0.10)[text/plain];
	RWL_MAILSPIKE_POSSIBLE(0.00)[52.101.69.2:from];
	ASN(0.00)[asn:8075, ipnet:52.96.0.0/12, country:US];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[52.101.69.2:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2603:10a6:10:50f::10:received,2603:10a6:20b:740::16:received];
	RCVD_TLS_LAST(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	DKIM_TRACE(0.00)[arm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 2308C4500A
X-Spamd-Bar: -----
Message-ID-Hash: 2EHHFHALKRMSXRBYZUPBATEVIOV2E66B
X-Message-ID-Hash: 2EHHFHALKRMSXRBYZUPBATEVIOV2E66B
X-MailFrom: Jerome.Forissier@arm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: nd <nd@arm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/2EHHFHALKRMSXRBYZUPBATEVIOV2E66B/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjIvMTIvMjAyNiAxMToxNywgSmVyb21lIEZvcmlzc2llciB3cm90ZToNCj4gSGkgT1AtVEVF
IG1haW50YWluZXJzICYgY29udHJpYnV0b3JzLA0KPiANCj4gT1AtVEVFIHZlcnNpb24gNC4xMi4w
IGlzIHNjaGVkdWxlZCBmb3IgcmVsZWFzZSBvbiAyMDI3LTAxLTE1LiBOb3cgaXMgYQ0KPiBnb29k
IHRpbWUgdG8gc3RhcnQgdGVzdGluZyB0aGUgbWFzdGVyIGJyYW5jaCBvbiB5b3VyIHJlc3BlY3Rp
dmUgcGxhdGZvcm1zDQo+IGFuZCByZXBvcnQgb3IgZml4IGFueSBidWdzIHlvdSBlbmNvdW50ZXIu
DQo+IA0KPiBQbGVhc2Ugc3VibWl0IHlvdXIgVGVzdGVkLWJ5IHRhZ3MgYW5kIGFueSBvdGhlciBj
b21tZW50cyBvbiB0aGUgZm9sbG93aW5nDQo+IEdpdEh1YiBwdWxsIHJlcXVlc3Q6DQo+IA0KPiBo
dHRwczovL2dpdGh1Yi5jb20vT1AtVEVFL29wdGVlX29zL3B1bGwvODQwNw0KPiANCj4gSSB3aWxs
IGNyZWF0ZSB0aGUgZmlyc3QgcmVsZWFzZSBjYW5kaWRhdGUgdGFnIDQuMTIuMC1yYzEgb24gRnJp
ZGF5LA0KPiBKYW51YXJ5IDFzdC4NCj4gDQo+IE1vcmUgaW5mb3JtYXRpb24gYWJvdXQgdGhlIHJl
bGVhc2UgcHJvY2VzcyBpcyBhdmFpbGFibGUgYXQ6DQo+IGh0dHBzOi8vb3B0ZWUucmVhZHRoZWRv
Y3MuaW8vZW4vbGF0ZXN0L2dlbmVyYWwvcmVsZWFzZXMuaHRtbA0KDQpJIGhhdmUgbm93IGNyZWF0
ZWQgdGhlIDQuMTIuMC1yYzEgdGFncyBpbiB0aGUgZm9sbG93aW5nIE9QLVRFRSBnaXRzOg0KYnVp
bGQgb3B0ZWVfY2xpZW50IG9wdGVlX2RvY3Mgb3B0ZWVfZXhhbXBsZXMgb3B0ZWVfZnRwbSBvcHRl
ZV9vcyBvcHRlZV90ZXN0DQoNClBsZWFzZSBwcm9jZWVkIHdpdGggdGhlIHRlc3RpbmcuDQoNClRo
YW5rcywNCi0tIA0KSsOpcsO0bWUNCg0KUFM6IEhhcHB5IG5ldyB5ZWFyIDopDQo=
