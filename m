Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0801606A32E
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 07:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZFqaRVL8
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id DF4DD50363
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 07:37:33 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZFqaRVL8;
	dkim-atps=neutral
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010017.outbound.protection.outlook.com [52.101.69.17])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5BFB644ED2
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 07:37:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OJYRxsotHNlQOYM9QgGne+EIJepb5q7guPIwmvH30FgjG2C7G2TYydPIMWV/QKgTq0Oh8x3OLKl0oGo3lBz+C/bk6VvTyR7WgC7NQuMcEwBXGkkulr2PHpYdQ8t5Lmfme/GIvbumrfmm3cgodW7661ZXWP3VWUEYUPRvqb8nPf1D9HPL86A/hHtqA1JmotvRX0Xa0xU/oJHSMVRlY+4jM+MV6sGuAn3yAC5QUiokiinf1UlAffmD4IZLyTuPnJtQg9zVAhNvsx+pMzzrlVIbYYZ7szoOZmv3iLLmlUry6c4xZU3RiSvV6qaduyEHd6CChsgV3n5bcLdR7YZgHhbIyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KsRaSqssZZdF/tBSZKHLF9iZ1rY+X56mczGp7jt8eG8=;
 b=cLWDe+zp76DsitdmjK9rpUz5peW97Q6ChDpNALbSatCmT5/IiV5rLoGZe9mQgg2C6yjwBA0jepI58PO9GcLKchrwnuJz0z6BwGy81Xev3sOLH+cWpGCLKHQNu7MG1uqdUUzwCy71QRj8Cf/5L+rzN0b0P+k7u/7kOoIHfk49daM0c5Jqa1SeBGdSl/iTew8ZjotdejsbL2fsW+ckV3SP7neaAYCdt4u/dnWlVx/8sHnEeB+GqoxOP+Dmb4RkqLIPKt0B5DeULSk/CS1hm3ig++YSd74nWJrUBEhIN6BTi2aYsWPX5aa5Rjasmnn+FaFLE2rTBt9A0UYhD0LTSh6waw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=linaro.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KsRaSqssZZdF/tBSZKHLF9iZ1rY+X56mczGp7jt8eG8=;
 b=ZFqaRVL8Foy5Hd+9hM2s7TgQtwFes3XyvPAIkbu8KrU7FnXspJgsTg2E6p+nOSWgMx6s7bevbQ5VPVn6rIJkR6tBLjC0SNzD8xZgsUKDkTJh+MFVmFrtx5HKun6zjMS1Ur3ywi4i135HEejMmbG5/nffJJ8LmzG66j035Sh+bF51R/GdWh6tott82Gnq9RRbkfTV64MmgkD0eYXl2vIAIIvCvYMrVpsrjSUwWFL9xEk666keHV6i10Cwy417H2p/KqD21KlZoQYn/LwuFVbMolf7dzisb06HUYNRc5Gb/UnRVv1kJjUnAPSyz0Uh2r15zr8kYhy4tAHeofLZUuuX9g==
Received: from AS4P195CA0037.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:65a::26)
 by PA2PR10MB8849.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:426::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 07:37:23 +0000
Received: from CPH1EPF00000520.eurprd04.prod.outlook.com
 (2603:10a6:20b:65a:cafe::4b) by AS4P195CA0037.outlook.office365.com
 (2603:10a6:20b:65a::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 07:37:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF00000520.mail.protection.outlook.com (10.167.241.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 07:37:23 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 08:38:34 +0100
Received: from [10.48.87.127] (10.48.87.127) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 08:37:22 +0100
Message-ID: <5a632d63-44a5-4668-99ea-67f55b78b8e7@foss.st.com>
Date: Fri, 11 Dec 2026 08:37:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed
 firmware
To: Mathieu Poirier <mathieu.poirier@linaro.org>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
 <axrWvrAW_Gxg1t1D@p14s>
Content-Language: en-US
From: Arnaud POULIQUEN <arnaud.pouliquen@foss.st.com>
In-Reply-To: <axrWvrAW_Gxg1t1D@p14s>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000520:EE_|PA2PR10MB8849:EE_
X-MS-Office365-Filtering-Correlation-Id: 9915d7b7-f01c-4e70-6046-08df57599896
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|4143699003|7136999003|261009221727099003|6133799003|261009221227099003|261009223327099003|261009220027099003|261009223027099003|13003099007|22082099003|18002099003|10067099003|261102123227099003|261022115727099003|261021135927099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 
	0BNLVMGYBQqgohWI5RBoz3CTNiYgBhnCQbDiYgbMXpKaNnoy0JPp6eWnWzaJa/kNrtAf6NyB7cPzpM1cccJQqsLMgedueHqmQ6MNjdVky3ywpM+/kndZxQ/VHD2e0A4hB6Hnw19n7GVE20XS/Gw2Jn4NLHFk4dxy6T028UJJGY4Y1L0PtpDEefJXbWo9M9ZI2dsiA84w740CLMo9Fz/6+fkNoPYYEPUVqg6CCVUq5lhE2jGfzDFWyzVYJEjFaAdnx6mBoPH70TxdpxSd+xkew+HT78Zjnl9U9ZyNsMtDMy8lyQ0LUpkv8aK1hqlw1tSI9AyRuSIro+6xBHhWfctJHxC9aJgRIGvmBSKFzEsJtGRzMB6I5nqcmJKvAyOa04CVSeAo8khB3Axh+zPChA/AGVnUTt+MrXYtFf5NK3NAsvQ47AMkNvgmipsgV6TZTtgOheO3CvuFMJxkj3B1e+CxaRyxAjm5JFpR5MKh/5EmwosSEe4j7SieaTn5wHfRsunhnOdRgksSvbuGoUIs35KtVSaEgGp0wA1bc2OTmkmMEZMjiudOT32yoWTBdZc3Qv0YVGmXGJym7GZG9NXRv9yOsQjvJ4ObyABnAL9oeJ3ndU/cUotcbGn7FW7ilAbRpIgbGXQYQ6/N+wvgKY9XIA8xiw==
X-Forefront-Antispam-Report: 
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(4143699003)(7136999003)(261009221727099003)(6133799003)(261009221227099003)(261009223327099003)(261009220027099003)(261009223027099003)(13003099007)(22082099003)(18002099003)(10067099003)(261102123227099003)(261022115727099003)(261021135927099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	zmpPjZEUjXGa3ufDoup6lQuRubeC3zJ61sqW7mhHqAtgahCr4SbmCR4SXvhJ8+OiFuRqJS24VsZOdPVWMol4gqAcK1xStCAU2mwdxxhC8FLOFsLzyzl7WTpGw6YOGXE+aFw75/2glQGUm2IZysqP3XopSStG5apwJLB6W4/xDTl5BROSb+Ggj3SQD/AT8aNqR5q2mSvfNot4OPbLjBcTsayF3SnS1GRDy/udhjylEmFO4fawHM3m2CYOxdO2OO737Qf1AUAvZGdpO0Zy8E3kj9kgNlarcX8wGJBpLUY9PlR8BjiSGUFZ9NjfIPyhN3JPRAyz2VOh4jk/dRU56H5gNcWzvQ+aQugGnl/bfS8r1/2Xvv/3G+f/aeRQ/f0SQc1kP5QeitIpzm39xmkfvZAJv9xGPpr+ZJusvJFFzZT2e7sU6h970/Tt53ZqMOmD0o5C
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:37:23.2692
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9915d7b7-f01c-4e70-6046-08df57599896
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	CPH1EPF00000520.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8849
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.50 / 15.00];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	DMARC_POLICY_ALLOW(-0.50)[foss.st.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:52.100.0.0/15];
	R_DKIM_ALLOW(-0.20)[foss.st.com:s=selector2];
	MIME_GOOD(-0.10)[text/plain];
	BAYES_HAM(-0.00)[39.67%];
	DKIM_TRACE(0.00)[foss.st.com:+];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[16];
	FREEMAIL_CC(0.00)[kernel.org,gmail.com,foss.st.com,pengutronix.de,vger.kernel.org,st-md-mailman.stormreply.com,lists.infradead.org,lists.trustedfirmware.org];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:8075, ipnet:52.96.0.0/12, country:US];
	FROM_HAS_DN(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[52.101.69.17:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2603:10a6:20b:65a:cafe::4b:received];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	HAS_XOIP(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[52.101.69.17:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 5BFB644ED2
X-Spamd-Bar: /
Message-ID-Hash: ZTRER52OA5L3QLSLPQ5VL5WIS67BPF2A
X-Message-ID-Hash: ZTRER52OA5L3QLSLPQ5VL5WIS67BPF2A
X-MailFrom: arnaud.pouliquen@foss.st.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>, linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/ZTRER52OA5L3QLSLPQ5VL5WIS67BPF2A/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Mathieu,


On 12/10/26 17:43, Mathieu Poirier wrote:
> This set doesn't apply to rproc-next.

Ok I Will rebase it

Thanks,
Arnaud

> 
> 
> On Wed, Dec 02, 2026 at 03:48:16PM +0100, Arnaud Pouliquen wrote:
>> Main updates from version V22[1]:
>> --------------------------------
>>    
>> This version drops the devicetree node describing the OP-TEE remoteproc
>> Trusted Application (remoteproc-tee.yaml and its
>> "80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
>> Application is a firmware service, discovered on the TEE bus by its
>> UUID, so it does not need to be described in the devicetree.
>>
>> The st,rproc-tee property now references the OP-TEE firmware node
>> itself, followed by the remote processor identifier assigned by the
>> secure firmware.
>>
>> The mode is selected per remote processor: a remote processor without
>> st,rproc-tee is still controlled directly by Linux, so both modes can
>> coexist on a platform with several coprocessors (stm32mp2x).
>>
>> As a consequence, this version:
>> - drops "dt-bindings: firmware: Add TEE remoteproc service binding";
>> - updates st,stm32-rproc.yaml: st,rproc-tee references the
>>    linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
>>    example no longer defines a firmware node;
>> - updates remoteproc_tee.c: the TEE client device no longer gets a DT
>>    node, and rproc_tee_register() checks that the phandle targets a
>>    linaro,optee-tz node.
>>
>> It also addresses Sashiko review findings on v22:
>> - remoteproc_tee: fix a deadlock between rproc_tee_register() and the
>>    auto-boot work, make the teardown paths uninterruptible, always call
>>    rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
>>    backend while remote processors are registered, and validate the
>>    resource table address and size returned by the TEE;
>> - remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
>>    errors when OPTEE is built as a module;
>> - rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
>>    LPAE;
>> - stm32_rproc: parse st,rproc-tee once, fail instead of deferring
>>    forever when the OP-TEE node is disabled, and keep the original
>>    remove ordering.
>>
>> More details are available in each patch commit message.
>>
>> Main updates from version V21[2]:
>> --------------------------------
>> This version removes the st,stm32mp1-m4-tee compatibility string,
>> which no longer seems to be accepted by the Devicetree maintainers.
>> As a consequence, the stm32-rproc-tee driver, introduced to simplify
>> the code, is removed. The STM32 integration reuses the existing
>> stm32_rproc driver implemented in V19.
>>
>> Main updates from version V20[3]:
>> --------------------------------
>> To address Rob's concern on v20 concerning resource declaration under
>> the tee node, the child-parent hierarchy was replaced by a phandle.
>>
>> Main updates from version V19[4]:
>> --------------------------------
>> Introduction of a dedicated stm32_rproc_tee.c driver and of the
>> remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
>> since).
>>
>> [1] https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/
>> [2] https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/
>> [3] https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/
>> [4] https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/
>>
>> Tested-on:
>> ---------
>> commit b6a9fa34ce41 ("Linux 7.4-rc4"), STM32MP157C-DK2 with an OP-TEE
>> build providing the remoteproc Trusted Application.
>>
>> Description of the feature:
>> --------------------------
>> This series proposes the implementation of a remoteproc tee driver to
>> communicate with a TEE trusted application responsible for authenticating
>> and loading the remoteproc firmware image in an Arm secure context.
>>
>> 1) Principle:
>>
>> The remoteproc tee driver provides services to communicate with the OP-TEE
>> trusted application running on the Trusted Execution Context (TEE).
>> The trusted application in TEE manages the remote processor lifecycle:
>>
>> - authenticating and loading firmware images,
>> - isolating and securing the remote processor memories,
>> - supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
>> - managing the start and stop of the firmware by the TEE.
>>
>> 2) Format of the signed image:
>>
>> Refer to:
>> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57
>>
>> 3) OP-TEE trusted application API:
>>
>> Refer to:
>> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h
>>
>> 4) OP-TEE signature script
>>
>> Refer to:
>> https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py
>>
>> Example of usage:
>> sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem
>>
>> 5) Impact on User space Application
>>
>> No sysfs impact. The user only needs to provide the signed firmware image
>> instead of the ELF image.
>>
>> For more information about the implementation, a presentation is available here
>> (note that the format of the signed image has evolved between the presentation
>> and the integration in OP-TEE).
>>
>> https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds
>>
>> ---
>> Arnaud Pouliquen (6):
>>        dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
>>        remoteproc: core: Introduce rproc_pa_to_va helper
>>        remoteproc: Introduce optional release_fw operation
>>        remoteproc: Add TEE support
>>        remoteproc: stm32: Create sub-functions to request shutdown and release
>>        remoteproc: stm32: add OP-TEE backend support
>>
>>   .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
>>   drivers/remoteproc/Kconfig                         |  11 +
>>   drivers/remoteproc/Makefile                        |   1 +
>>   drivers/remoteproc/remoteproc_core.c               |  56 ++
>>   drivers/remoteproc/remoteproc_internal.h           |   6 +
>>   drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
>>   drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
>>   include/linux/remoteproc.h                         |   6 +
>>   include/linux/remoteproc_tee.h                     |  88 +++
>>   9 files changed, 1153 insertions(+), 90 deletions(-)
>> ---
>> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
>> change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281
>>
>> Best regards,
>> -- 
>> Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>>

