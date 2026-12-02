Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97475606A31A
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 14:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZejEXBBW
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id EF1194551C
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 14:49:45 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZejEXBBW;
	dkim-atps=neutral
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011061.outbound.protection.outlook.com [40.107.130.61])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id C0BDA44EF3
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 14:48:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R4owdHJLBYbce4aR8Xy67qCTL9NcDzvmT/ccGvktSoN3PVqh4DWgWzPZK3Ajg3iq6c2PkQewYIGWzw/p1+4nee2g/4Pt84CiLpvwKN5e1nIIcenhbBebqDFJMe5BtK+lrX9TJJk1IpyV/3h4fmjdWUfDdv9TJh8Tgyebi+LJ4dLCSaE0M34TTVnrAHTP4t3d50WqtjSJfBacwHPbQyG0+uPaEGrBQrZUUDXIaf5SHIyYMynyHw7Eew8vBJnWHf9LTxV50pbN9OxcLEoZD8IpAWolBxW7oFn2LvPvI06qwtCSlHD13yv8murK5P6RnXya/4aA79P+gJIv3APzw6xWqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NKA98dJ5yezjxePZG3LzFimqX4f5Pqy1tbslB9pz4Ts=;
 b=eEvG//pu930xIrGZZtisZYe6IoKV4rqvhJMNGJFhhTE7BzjWD4KzfGuOqrdMgsTIo+jdx+rg/lUFhxuGb9xds9YSWwmeuL13f3YthmFM46YNPaGolC8uamcCp6tY/rSQOOMeZ90d+tt/7KHR/J1JKzv3JYUZK8OtrURSXEBJpHUzBanpeLEw/tT/rI6aBRk0eGtMyRcoTLMSfcyar22YUG43vkqcAXtnQ3HE9OKhCAFgiXNWY2liKTt9B8IFgfF7BvXvZSwbflwaDoRimugBdhR8WkKoEpwHlxwiPCNMziNo9xPj3I5QR9LQZu9k0AtxcqJUEuDQvXfKrJ1quZcyMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NKA98dJ5yezjxePZG3LzFimqX4f5Pqy1tbslB9pz4Ts=;
 b=ZejEXBBWs4iNvz9CR+J3//fsMzSeKWOVCBC4B/d1Sqba6HESSKUwmaVLruoJbRykj0UFHIzok7E89ogz7nFYWakL0QANGDxlzML0JUdhGvgJwzNslFvN8N609cvZjl+W1no3HrwvARuPJNn+t6IChz8VHwzqbYSaeWcx7XIPl7uJ1k2Q1Hq19MdW6PrxmG7zWBjfkXarFrNpBiy46OeQ8akI8cv/3VslySO4CS+03k2Gsg1FV6kED4+EXTaqJSFl/gHjWOeQPIqxb8m2CU3gRM6CxPrbGXlkc1iHJzDP2dix/GWod0hRwkIe0bujEcH6h0Gthf5GhFBlvO+b+OQbPg==
Received: from AM6PR05CA0024.eurprd05.prod.outlook.com (2603:10a6:20b:56::15)
 by PAXSPRMB0021.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:285::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:48:35 +0000
Received: from CPH1EPF0000052B.eurprd05.prod.outlook.com
 (2603:10a6:20b:56:cafe::38) by AM6PR05CA0024.outlook.office365.com
 (2603:10a6:20b:56::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 14:48:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000052B.mail.protection.outlook.com (10.167.241.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:48:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:49:54 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:48:34 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Wed, 2 Dec 2026 15:48:18 +0100
Subject: [PATCH v23 2/6] remoteproc: core: Introduce rproc_pa_to_va helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-rproc_tee_v23-b4-v23-2-bac8e36eb405@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052B:EE_|PAXSPRMB0021:EE_
X-MS-Office365-Filtering-Correlation-Id: 0da53656-45cd-48ad-8407-08df508357f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|7416014|82310400026|376014|1800799024|23010399003|36860700016|11063799006|6133799003|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261021121427099003|261102130727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 
	uxa2o2Hp3DBk968kBb0cPMjJZ0m538IzBJYGXgdlh0qDD2ivvBJJhx+Fyr0pYGpzzkvcYjURkoGPlGTjJjtsKT6MT2u6k+6IaJRvYEFUXbWynNz0KRdFDMfRQtGCqAssPvzpVgvEiM6qkOwfYTf2AMnWqPBnCXKmVF00k5J+dM74r75qNFi02yovvEwG7Qpg5iwMxpkmOPI/vtMVHtoe9lorSokUbAc9mRnNX2R1gqUqfe5HyBb1TQTJVjT1wuYaAQCnOi1sNBbWFAqPp9hzvLxPfLIgxvZ4ie7RB/D2ha1uZhB+jlz69fHFjVbkw6oOYvumFCmNJcC136IMEdrZPfkUfpZcFz+ZN9dmC8EUwtFt3VeCXgH53jmwKvpm+odf+NFT2qOkaUDxID3yzfkYiNgqCLk3EUSqebasH0Hpu4M0+Brz7k25cCV7RcYnHMLvLJylo/xNTorMw+V8TnIbXRXlHKyHdwVh9BhU1TK2GjxkVLp4X4stfPY23QLUVTe3rxfF5ijXjw/R/kA+wrvnImGe/QHOlmV8KJ2qIMxBGekldqHiLVxBWHPan4paVmTIEvaxrtMjV9S9x2iXwIr6/GSQfAHn39NwbpuP0oEhJNSxjgBl03OjxZPYVjR+LyudeJTE5eXzbOxSnK3UXmDQsgUlPAPssDCBkpLFYO6awMTiF5yrA3j/FK0MQV4er8TS2QZMOw1vfWgbWm7z5LKNX4dkuSrzctWbQLgGSgDIF+ihxKVc07cEhMjdQ3SklOua
X-Forefront-Antispam-Report: 
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(1800799024)(23010399003)(36860700016)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	MX+jEqjWPLnsgklbyX3GUR+ZuNuNzRAA3obTcg37cj/bxklXXFO36CNxxuF+dmqpAsFP6KXAX/2IeTbMYN0rHF0LIm7CxbrhS+8IhsDS0mONIsowZbe1sEdKkNJ64KuEbJJUOZotFUQIanRZR3nH49qOV8P4fLTw4YJbSUGGV5mlABcHG1SKGWc3Vnw+caVpxzmmRigPlppBm3ueWhvc2ciHblmkOsrmjiYV1HeJ0HbB9auaF+yFyMho94tXb/mgbRtm1SC4/znj2KfUooRrq/NeCf5wtdtSLSMO+vDGZt5noe6qjOqYL1lFyFbrDO/wx5mlIz4cXRCu1wMTfm9D7ig4LQ2BnNyQ3fMO3weHmyz9lzcBLK8Ff1qPfgXw0JdZiKybHqrjvDbZi54Od2NuXYo4ov/qOQTI34Uh/F9ASwlezTIsQtty9J3MPAc/Wizj
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:48:35.5378
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0da53656-45cd-48ad-8407-08df508357f3
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	CPH1EPF0000052B.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXSPRMB0021
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.50 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	DMARC_POLICY_ALLOW(-0.50)[foss.st.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:40.107.0.0/16:c];
	R_DKIM_ALLOW(-0.20)[foss.st.com:s=selector2];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[17];
	DKIM_TRACE(0.00)[foss.st.com:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	FREEMAIL_TO(0.00)[kernel.org,linaro.org,gmail.com,foss.st.com,pengutronix.de];
	ASN(0.00)[asn:8075, ipnet:40.104.0.0/14, country:US];
	FROM_HAS_DN(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[40.107.130.61:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2603:10a6:20b:56::15:received];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	HAS_XOIP(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[dt];
	ALIAS_RESOLVED(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[st.com:dkim];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[40.107.130.61:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: C0BDA44EF3
X-Spamd-Bar: ---
Message-ID-Hash: K2R4DMPJYDWSA3RHCOUBMN22WLNCVVN3
X-Message-ID-Hash: K2R4DMPJYDWSA3RHCOUBMN22WLNCVVN3
X-MailFrom: arnaud.pouliquen@foss.st.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/K2R4DMPJYDWSA3RHCOUBMN22WLNCVVN3/>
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

When a resource table is loaded by an external entity such as U-boot or
OP-TEE, we do not necessarily get the device address(da) but the physical
address(pa).
This helper performs similar translation than the rproc_da_to_va()
but based on a physical address.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
V23 updates:
- use phys_addr_t for offset to avoid truncation with LPAE

V22 updates:
-  use size_t for offset and remove its comparaison with 0
---
 drivers/remoteproc/remoteproc_core.c | 50 ++++++++++++++++++++++++++++++++++++
 include/linux/remoteproc.h           |  1 +
 2 files changed, 51 insertions(+)

diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
index 23f8539a99bd..e31c6b209424 100644
--- a/drivers/remoteproc/remoteproc_core.c
+++ b/drivers/remoteproc/remoteproc_core.c
@@ -225,6 +225,56 @@ void *rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
 }
 EXPORT_SYMBOL(rproc_da_to_va);
 
+/**
+ * rproc_pa_to_va() - lookup the kernel virtual address for a physical address of a remoteproc
+ * memory
+ *
+ * @rproc: handle of a remote processor
+ * @pa: remoteproc physical address
+ * @len: length of the memory region @pa is pointing to
+ * @is_iomem: optional pointer filled in to indicate if @pa is iomapped memory
+ *
+ * This function is a helper function similar to rproc_da_to_va() but it deals with physical
+ * addresses instead of device addresses.
+ *
+ * Return: a valid kernel address on success or NULL on failure
+ */
+void *rproc_pa_to_va(struct rproc *rproc, phys_addr_t pa, size_t len, bool *is_iomem)
+{
+	struct rproc_mem_entry *carveout;
+	void *ptr = NULL;
+	phys_addr_t offset;
+
+	list_for_each_entry(carveout, &rproc->carveouts, node) {
+		/* Verify that carveout is allocated */
+		if (!carveout->va)
+			continue;
+
+		/* try next carveout if pa is too small */
+		if (pa < carveout->dma)
+			continue;
+
+		offset = pa - carveout->dma;
+
+		/* try next carveout if pa is too large */
+		if (offset > carveout->len)
+			continue;
+
+		if (len > carveout->len - offset)
+			continue;
+
+		ptr = carveout->va + offset;
+
+		if (is_iomem)
+			*is_iomem = carveout->is_iomem;
+
+		break;
+	}
+
+	return ptr;
+}
+EXPORT_SYMBOL(rproc_pa_to_va);
+
 /**
  * rproc_find_carveout_by_name() - lookup the carveout region by a name
  * @rproc: handle of a remote processor
diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index 00019b1895e6..1acfd1bf25dd 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -405,6 +405,7 @@ int rproc_detach(struct rproc *rproc);
 int rproc_set_firmware(struct rproc *rproc, const char *fw_name);
 void rproc_report_crash(struct rproc *rproc, enum rproc_crash_type type);
 void *rproc_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem);
+void *rproc_pa_to_va(struct rproc *rproc, phys_addr_t pa, size_t len, bool *is_iomem);
 
 /* from remoteproc_coredump.c */
 void rproc_coredump_cleanup(struct rproc *rproc);

-- 
2.43.0

