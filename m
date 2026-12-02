Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635E7606A31A
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 15:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dP3nyMea
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id AC02F4551C
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 15:03:24 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dP3nyMea;
	dkim-atps=neutral
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011060.outbound.protection.outlook.com [52.101.65.60])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9271844F32
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 15:03:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTkbBRIFTazIp+e0seLm2e/EDTluZKEYI4HLFLm0D5Wticrv09fmwWLqLoaNZXw5++nPoXNQFcmT67ccNBGlO6csHk7NGMMrAFCih+N/Ln8kfC1VAGtAX9GEoK0ZdlQGVq3rN9rln5YjkGZx9xvfXDW9IWSA8rcJj0Fzo+xDA8zoMcI8a28mypXxycjUEpg+g3vm/vA/Xv10OINkNq4dAXPDmuC5RxV9gzecXHUIVCypi9ad2fuNluwxfn1LbMB3zNaZ7P94bGk5MQZpiJ/iXgaXmjk3RZzpMaFDuN2rE/9t4SSOcJFjpT1SOOPNJCioLBvsk99moFJ5oOKHjv+nYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9zuQOoWA8zKi9ocw/SUO9Bx0qdRlKX/SSTjOEVS8N9E=;
 b=xGpswOoYMp7xOIM8UWkO4SflzkwylnPN9QLnowweoxfIkienLsIsOmpw3YSRmEUXZay6sCgsBtxxMbJiQWysc/rQPmnf0tmGkmpv5+pUbrjwrq13ii69rXBRJn3B9Ldzuw3NkhNtgXCMkjNSwfuq+R84fSHDX2zTpRhsRAAly4DKEUb1Yrvc3lZVUHJbL1Bmv9HboFYwQaS1XRRDhIC8k5lAKWwObN/l1PGZvNeHclnHXewhIIhS2KS1EiPSeSLv9ZKsWIytlb3XOUlbwwhQT7s2M26GIm5Hs9pYU4OsquAd1I+ruFdJMoj19zLqSB+kgjsBlzQ2wPPOcH0zF5xPsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9zuQOoWA8zKi9ocw/SUO9Bx0qdRlKX/SSTjOEVS8N9E=;
 b=dP3nyMeaSwUtzIGH+7H8CHIcmJ9dczI75IPpS4KUZkx2YGrcUc0EkfPwK/NusIF/ynAEun5vvOWdEkBe0YqVVytjLbUpptlr1qaXBx4URETeq7WdBrtImnueqty6/wAlDav6dSaU3kgtzfkHFGPqmTTSN3dt+gbDF7zsKM105YqIH9HJ8OictxX2cNkhE/zNQignfXj+J4TmpHpjtRwIgncMId0a56LPhusYn0EmqY9YjBT5ux+JfZIf2Wmq72UY5IuSyG4CVQr6SdUGr82x6KsXVNDwu6DoHgrzjUMudIFwckaQr3k3FBHz/U97+nsCm5BBQJernQ1d0UwLWwJgUQ==
Received: from AS4P192CA0044.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:658::8)
 by GVXPR10MB8342.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1e7::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:48:37 +0000
Received: from ZR1PEPF0000E463.eurprd04.prod.outlook.com
 (2603:10a6:20b:658:cafe::53) by AS4P192CA0044.outlook.office365.com
 (2603:10a6:20b:658::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:48:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E463.mail.protection.outlook.com (10.167.241.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:48:37 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:49:43 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:48:36 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Wed, 2 Dec 2026 15:48:21 +0100
Subject: [PATCH v23 5/6] remoteproc: stm32: Create sub-functions to request
 shutdown and release
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-rproc_tee_v23-b4-v23-5-bac8e36eb405@foss.st.com>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
X-Mailer: b4 0.13.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E463:EE_|GVXPR10MB8342:EE_
X-MS-Office365-Filtering-Correlation-Id: 90d171d7-26ce-43e5-c15a-08df508358ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|6133799003|18002099003|921020|56012099006|261028144727099003|261021121427099003|10067099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 
	Ic6MQCREoWqfXj5htPZ0iFddDL8iwZ1dBfY3/WDp3IfAeehVBNPCqjzv1zncGSjcLK7xeL+2nTDLFmbQrw6S96aVTXEz2h8f+XqqeikFsKsZmPGKX9WzVVPo3DD5ajccJHiwpiXqNmuzR3+9H/mzNRltrIlEVZo+ruI20IZKBqkuPYLjNuGoYa5JSaMth3NrWfzne8no32RwWVW0I69E7hdP5SgTOIB57DDVxKmr2ichaG7cdZEsxp03Y7IdLP6IbTaiIuekrEfAPpWn9nzeiy5eOSyIS+4xzhNmrgjU/OM2YGZrtQK135AbUJQNXpmBqOxlMxa9wB4OWXhVtNJAyVGsomd/DWgMIgor0IWgBxByczlA5mop5kfIWTZAJZD8z1Ixq5uQNifiIkuj7cHKgw8gva4YZMO0mFGowaYq7K5FPM88hTKM0otPCH1aS5ZOfcR3zH9dtmwCRA23yQKkQnqiJEx9mCbFSjznWQYJFuuuchp3EImCErJnyPvoKKIExXlF6OzKtjnrPSrEn+skihnqAarASIr9gBjaww5OJpu3tySvv2kIFi3mudAmPTFC2Jb0s2im8nnmS4lJcFIQkbh2OB5EVglnzQOx4ZTiN6O5ZBVOf+ObDujWvncKcuuzMtlEhElCi/fR0+KzGbcJ+sO5Pi+KDjgl6xd93V5Z+aF7T6fBKloNaSLYEL9dbOED/YiWF93Le+Nd4u+MmCWCmxKvocf+yEsoKVBPYX3/pWxwPEW9K6knye3nhrvle94/
X-Forefront-Antispam-Report: 
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(6133799003)(18002099003)(921020)(56012099006)(261028144727099003)(261021121427099003)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	1CbrFYM8UBBbwd8Lq16Lj/CuOmuvhVsG9jSRw5jdiyOdLl34Lli4X2B1GXmsKIGyFMOsFJYKo7kLku495LDNeDKj0cLOjc8CDAA+PHbBwgrGAON7kC5TM5t6cp2m1o3NJRQ/PAypqWezyaVRlwIyhYm18oNVIIdVLpJ+RzTPzMaqYyRTbzg7im5Lfthl8hVztUXfqXWAdCj90FcBm/7YAZHlvUdWOJ7QcENHD/7unjYkMFbrtJ3syt4aZPC2am22cm7dKWqb2Ymv+g2YxZswLyuJfviBjpmABF9tKiJV50vD10iTxcN6UOyNK6BiHlzoPEa73fxu+EtwTGwwlDcvaT5QTUf6htcCEiAhnRFsHy4yX07FTrAiLrC41KIJG5AvX+pgmtMMuOAuHFKp7r9LC63qxZ0jFkNMQu9uqsnZseLceO8UJNYfvcqesZlUjxVW
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:48:37.3698
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90d171d7-26ce-43e5-c15a-08df508358ff
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	ZR1PEPF0000E463.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8342
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	DMARC_POLICY_ALLOW(-0.50)[foss.st.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:52.100.0.0/15];
	R_DKIM_ALLOW(-0.20)[foss.st.com:s=selector2];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_TO(0.00)[kernel.org,linaro.org,gmail.com,foss.st.com,pengutronix.de];
	DKIM_TRACE(0.00)[foss.st.com:+];
	ASN(0.00)[asn:8075, ipnet:52.96.0.0/12, country:US];
	FROM_HAS_DN(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[52.101.65.60:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2603:10a6:20b:658::8:received];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	HAS_XOIP(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[52.101.65.60:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9271844F32
X-Spamd-Bar: ---
Message-ID-Hash: 4B7X536E4A3J2CLKNI4JJJPIDPYSV3M7
X-Message-ID-Hash: 4B7X536E4A3J2CLKNI4JJJPIDPYSV3M7
X-MailFrom: arnaud.pouliquen@foss.st.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/4B7X536E4A3J2CLKNI4JJJPIDPYSV3M7/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To prepare for the support of TEE remoteproc, create sub-functions
that can be used in both cases, with and without remoteproc TEE support.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
 drivers/remoteproc/stm32_rproc.c | 82 ++++++++++++++++++++++++----------------
 1 file changed, 49 insertions(+), 33 deletions(-)

diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
index b1d73ffc8a14..ca1feaab20dd 100644
--- a/drivers/remoteproc/stm32_rproc.c
+++ b/drivers/remoteproc/stm32_rproc.c
@@ -180,6 +180,52 @@ static int stm32_rproc_mbox_idx(struct rproc *rproc, const unsigned char *name)
 	return -EINVAL;
 }
 
+static void stm32_rproc_request_shutdown(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err, idx;
+
+	/* Request shutdown of the remote processor */
+	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
+		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
+		if (idx >= 0 && ddata->mb[idx].chan) {
+			err = mbox_send_message(ddata->mb[idx].chan, "detach");
+			if (err < 0)
+				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
+		}
+	}
+}
+
+static int stm32_rproc_release(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err = 0;
+
+	/* To allow platform Standby power mode, set remote proc Deep Sleep */
+	if (ddata->pdds.map) {
+		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
+					 ddata->pdds.mask, 1);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set pdds\n");
+			return err;
+		}
+	}
+
+	/* Update coprocessor state to OFF if available */
+	if (ddata->m4_state.map) {
+		err = regmap_update_bits(ddata->m4_state.map,
+					 ddata->m4_state.reg,
+					 ddata->m4_state.mask,
+					 M4_STATE_OFF);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set copro state\n");
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 static int stm32_rproc_prepare(struct rproc *rproc)
 {
 	struct device *dev = rproc->dev.parent;
@@ -481,17 +527,9 @@ static int stm32_rproc_detach(struct rproc *rproc)
 static int stm32_rproc_stop(struct rproc *rproc)
 {
 	struct stm32_rproc *ddata = rproc->priv;
-	int err, idx;
+	int err;
 
-	/* request shutdown of the remote processor */
-	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
-		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
-		if (idx >= 0 && ddata->mb[idx].chan) {
-			err = mbox_send_message(ddata->mb[idx].chan, "detach");
-			if (err < 0)
-				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
-		}
-	}
+	stm32_rproc_request_shutdown(rproc);
 
 	err = stm32_rproc_set_hold_boot(rproc, true);
 	if (err)
@@ -503,29 +541,7 @@ static int stm32_rproc_stop(struct rproc *rproc)
 		return err;
 	}
 
-	/* to allow platform Standby power mode, set remote proc Deep Sleep */
-	if (ddata->pdds.map) {
-		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
-					 ddata->pdds.mask, 1);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set pdds\n");
-			return err;
-		}
-	}
-
-	/* update coprocessor state to OFF if available */
-	if (ddata->m4_state.map) {
-		err = regmap_update_bits(ddata->m4_state.map,
-					 ddata->m4_state.reg,
-					 ddata->m4_state.mask,
-					 M4_STATE_OFF);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set copro state\n");
-			return err;
-		}
-	}
-
-	return 0;
+	return stm32_rproc_release(rproc);
 }
 
 static void stm32_rproc_kick(struct rproc *rproc, int vqid)

-- 
2.43.0

