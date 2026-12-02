Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E73606A31A
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 15:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=mikRa1UB
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 13C3C456E6
	for <op-tee@archiver.kernel.org>; Wed,  2 Dec 2026 15:04:31 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=mikRa1UB;
	dkim-atps=neutral
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011037.outbound.protection.outlook.com [52.101.70.37])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9857F456EC
	for <op-tee@lists.trustedfirmware.org>; Wed,  2 Dec 2026 15:03:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KEWu69atG5+th4UIVmKo900QTcaPo9hGcWoPBlgD09i1kcjRbUR3ajFbuymng6b2rZLwxhDOAMOSa23j1XAoShZLoYhtysMzwIWSo8rT7mSZfl59PGghWShRhynhi1CM+TnQgxlNBRA9xQBuYyq+bokQP0AUu+Ze/9G/0V16oLhlmXtBTVkLZBI0xL697mWeJWg9gS2g0mCWUzxJBiFmxe2tQwJ1jmj1tku0hBVgPPnqXWHY3frOIynbunJJeD6zHkFOc/CC6VDtnQa1RC/OsFAWRl2fVGzsYCD6aTvR+SPkBZv5/R+3nvd6EpxOCZ5x4pLQjRXdGEyrLgnglRmisQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hy3ORnVPBTl8cki+tyKALxl+QVh9VNo9zXwEiujcDTU=;
 b=K094zm4WIk63fsvQcRvpLZQvsJ1GpIIXLZn38bYzCJDMdjunLIzGXp4e4UWKtUyPx50+/Tm5/RCqRw8XLxUlWTUaO+kh2kz0i0MsMrCqcY0FqHX9cIU7TKkV6kgsLStkgI6KiU84IDQjLPzR7w8cKSyluXNOqMN6lrivpc9tEBf7O2xleo3gIwN3+9pYDIa+nlvfRKekSOnY4ThMjv3pXV3sjo3DlMSsJMSxC2lcKfcYgC1ikKavGJ1DjvY9SjLwyh9JDntd/9fU4LskLmIH9FGyzRQ5NzAQO5BEf23bDEuEkDy/1trlx4pgTt8kMsy7UWAj1RQtYPJgXm+rzhDftQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hy3ORnVPBTl8cki+tyKALxl+QVh9VNo9zXwEiujcDTU=;
 b=mikRa1UBLsCUzI+C7jTYOXAxd8Yi0Ib8iPSsHllsqLabepB+R09YgvKCqx22IO52sI5j1fb6dPMrE+EGj+ea0TVtOZ6gaurIbxYWNqn09wdT42h9Fi8Qx1bkNOJ/k2V5PTzztg0KQ6zIJ0QnkYEXa/1kcPobXGnirfuwIDl4zd5fz1uAkYgf6hTsJyKSkVm+DeQB9eR7K7cWFUfQnqTaadeoDSviD/AVfl/x6w/LoAp+ZID6u548UR4gUhLpTV7U8cM5TsQciuPvPlo+Qbjt42ISrihwErGlZVNlIp7+k6kK36AvyCBHBwd2nCBKeHLq99QKm35pFrL9lZZVWyLmRw==
Received: from OS6P279CA0018.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:33::10)
 by VI0PR10MB9660.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:311::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Wed, 2 Dec 2026
 14:48:38 +0000
Received: from CPH1EPF0000052E.eurprd05.prod.outlook.com
 (2603:10a6:e10:33:cafe::7b) by OS6P279CA0018.outlook.office365.com
 (2603:10a6:e10:33::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:48:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000052E.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:48:38 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:49:57 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:48:37 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Wed, 2 Dec 2026 15:48:22 +0100
Subject: [PATCH v23 6/6] remoteproc: stm32: add OP-TEE backend support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-rproc_tee_v23-b4-v23-6-bac8e36eb405@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052E:EE_|VI0PR10MB9660:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cbe05d4-6ac2-4f72-c391-08df50835991
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: 
	BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|1800799024|82310400026|921020|10067099003|56012099006|11063799006|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|18002099003|22082099003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: 
	J7Vt1aotpuldPpw+NdAzEHU8KkmLien0lNGAfcGQKDut4Haop8jlskcZfmtJqCJL/GbL2jZKtJ3XpSvIonyf5xwCyuz2s9GjleX4vG7ScpXAbWsuWm0P86CJCZTkUUFql1PF/d7JAQOmJJvuT4mq/LIMg60JiUz2gjsLIAX0D6x+pjUs6TmOLEWjqj0mT+XK+riX8QcH4gQ6Q08RvynU/qtbBh8l/jb+bzuQjXi1siFl5zB0L4ABpTMGU9ykdWzBvthgiYBiPVRIpCbS2nRxPlMcy36Wg7jVINNpv4G5tFSbtAbeUhF8k4XW20IaLpcDvVstOntSKEmAIZy7tMKtRdhEkCEbqfkmxoo7gR8fmKY6qrKiWeJjg81ZgygqaR8++4uqOpq2VqByWU0z3tvB2nTJ9Y/1itzVcD4NCREo06RcyXJT/p4gkahpa8BEaE4GK53HqkTvXLQtI9U6PaKXmshY3kcgSpsmIwX/Q/BUw2FP1FEM7BKxxWXYLa2rvnqcUZbvcaIts5TmddOYrKd+T4H8F4DF1a+eGawCnnpvHZDX1FfdfWrCHQVOLVtkloGcv3R7jkVzW/TOpY45nIqNcK9hZeyFlsxwaCg5AMCKSo6cCEcm6h2/w78HleTO9W4ng870HnJ+CtAzuEy6J4sokDq7R/xgdrB1fDBBf0yrtuj45WiaSSsSjy8A7/We6clstqm4Y6KhGYDxsRD+bWn09w==
X-Forefront-Antispam-Report: 
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(921020)(10067099003)(56012099006)(11063799006)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 
	Qn3vL7wu8PUR6+bvy4DTpcoIHkum9PASfhasg3FZLr6M+AqbykJHatauSRin/RbwoYWtLAHq7ySwTkUWJhLimuiExqsuz1DFdXFvejy+ubaIq5Bk6awyh50PD2xzwMtekF7S/+DwNNL/lpIaJQn5O8c4A9ddS/3lCtLCzN3YDLB3zDfgP7gHczia5nlQ3J36xE2eOXDQUk5s71kso6iH/zHnGvvRCAid5mWbm3ytMDdnRBtJyU5CcHg264ZHEqCmAdSz8aWQ2Kkwr5w64TmHvlh+28gYICm0WAzcc3EFmiBuHS3V5qMaI3IJijAJP+v1FngHu3z+sqsUevwSJOwppKVNAgFrxyNESSlF0OUd7ZYsS6vsAUA2QiKlxhGfY2cCVrvEk146mPiGMEVoiNM1ixbp2RlUdK443DUsTLWhbEc5xfKKZExlFyBUSihSHchK
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:48:38.2727
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cbe05d4-6ac2-4f72-c391-08df50835991
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: 
	CPH1EPF0000052E.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9660
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	DMARC_POLICY_ALLOW(-0.50)[foss.st.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:52.100.0.0/15:c];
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
	RWL_MAILSPIKE_POSSIBLE(0.00)[52.101.70.37:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[164.130.1.60:received];
	RCVD_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	HAS_XOIP(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[52.101.70.37:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9857F456EC
X-Spamd-Bar: ---
Message-ID-Hash: 4Q7DZAXM7Q5NGOPGE4GGBBVP3HI75U7K
X-Message-ID-Hash: 4Q7DZAXM7Q5NGOPGE4GGBBVP3HI75U7K
X-MailFrom: arnaud.pouliquen@foss.st.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/4Q7DZAXM7Q5NGOPGE4GGBBVP3HI75U7K/>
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

Integrate OP-TEE-controlled firmware loading into stm32_rproc, adding
support for the st,rproc-tee devicetree property.

When st,rproc-tee is present, the driver:
- parses the OP-TEE node phandle and the remote processor ID from DT;
  they are checked when registering with the remoteproc TEE backend
- uses the remoteproc_tee operation set and registration path
- keeps reset/holdboot handling only for the non-TEE case
- uses a TEE-specific stop sequence.

Notice that the attach/detach is not yet supported and should be part
of a separate patchset.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
V23 updates:
- parse st,rproc-tee once in probe, before selecting the rproc ops
- fail with -ENODEV instead of deferring forever when the st,rproc-tee
  node is disabled
- unregister the rproc before freeing the mailboxes and the workqueue,
  as before this patch
- v22: https://lore.kernel.org/all/20260414152904.1679724-8-arnaud.pouliquen@foss.st.com/

V21 updates:
- reapply the V19 patch as the stm32_rproc-tee driver can no more
  be used.
- update v19 patch to support the st,rproc-tee phandle.
- rework the commit message.
---
 drivers/remoteproc/stm32_rproc.c | 170 ++++++++++++++++++++++++++++-----------
 1 file changed, 122 insertions(+), 48 deletions(-)

diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
index ca1feaab20dd..09cf511237fe 100644
--- a/drivers/remoteproc/stm32_rproc.c
+++ b/drivers/remoteproc/stm32_rproc.c
@@ -18,6 +18,7 @@
 #include <linux/pm_wakeirq.h>
 #include <linux/regmap.h>
 #include <linux/remoteproc.h>
+#include <linux/remoteproc_tee.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
@@ -89,6 +90,7 @@ struct stm32_rproc {
 	struct stm32_rproc_mem *rmems;
 	struct stm32_mbox mb[MBOX_NB_MBX];
 	struct workqueue_struct *workqueue;
+	struct of_phandle_args tee_phandle;
 	bool hold_boot_smc;
 	void __iomem *rsc_va;
 };
@@ -226,6 +228,19 @@ static int stm32_rproc_release(struct rproc *rproc)
 	return 0;
 }
 
+static int stm32_rproc_tee_stop(struct rproc *rproc)
+{
+	int err;
+
+	stm32_rproc_request_shutdown(rproc);
+
+	err = rproc_tee_stop(rproc);
+	if (err)
+		return err;
+
+	return stm32_rproc_release(rproc);
+}
+
 static int stm32_rproc_prepare(struct rproc *rproc)
 {
 	struct device *dev = rproc->dev.parent;
@@ -653,6 +668,17 @@ static const struct rproc_ops st_rproc_ops = {
 	.get_boot_addr	= rproc_elf_get_boot_addr,
 };
 
+static const struct rproc_ops st_rproc_tee_ops = {
+	.prepare	= stm32_rproc_prepare,
+	.start		= rproc_tee_start,
+	.stop		= stm32_rproc_tee_stop,
+	.kick		= stm32_rproc_kick,
+	.load		= rproc_tee_load_fw,
+	.parse_fw	= rproc_tee_parse_fw,
+	.find_loaded_rsc_table = rproc_tee_find_loaded_rsc_table,
+	.release_fw	= rproc_tee_release_fw,
+};
+
 static const struct of_device_id stm32_rproc_match[] = {
 	{ .compatible = "st,stm32mp1-m4" },
 	{},
@@ -710,58 +736,59 @@ static int stm32_rproc_parse_dt(struct platform_device *pdev,
 		dev_info(dev, "wdg irq registered\n");
 	}
 
-	ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
-	if (!ddata->rst) {
-		/* Try legacy fallback method: get it by index */
-		ddata->rst = devm_reset_control_get_by_index(dev, 0);
-	}
-	if (IS_ERR(ddata->rst))
-		return dev_err_probe(dev, PTR_ERR(ddata->rst),
-				     "failed to get mcu_reset\n");
+	if (!ddata->tee_phandle.np) {
+		ddata->rst = devm_reset_control_get_optional(dev, "mcu_rst");
+		if (!ddata->rst) {
+			/* Try legacy fallback method: get it by index */
+			ddata->rst = devm_reset_control_get_by_index(dev, 0);
+		}
+		if (IS_ERR(ddata->rst))
+			return dev_err_probe(dev, PTR_ERR(ddata->rst),
+					"failed to get mcu_reset\n");
 
-	/*
-	 * Three ways to manage the hold boot
-	 * - using SCMI: the hold boot is managed as a reset
-	 *    The DT "reset-mames" property should be defined with 2 items:
-	 *        reset-names = "mcu_rst", "hold_boot";
-	 * - using SMC call (deprecated): use SMC reset interface
-	 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
-	 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
-	 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
-	 */
+		/*
+		 * Three ways to manage the hold boot
+		 * - using SCMI: the hold boot is managed as a reset
+		 *    The DT "reset-mames" property should be defined with 2 items:
+		 *        reset-names = "mcu_rst", "hold_boot";
+		 * - using SMC call (deprecated): use SMC reset interface
+		 *    The DT "reset-mames" property is optional, "st,syscfg-tz" is required
+		 * - default(no SCMI, no SMC): the hold boot is managed as a syscon register
+		 *    The DT "reset-mames" property is optional, "st,syscfg-holdboot" is required
+		 */
 
-	ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
-	if (IS_ERR(ddata->hold_boot_rst))
-		return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
-				     "failed to get hold_boot reset\n");
+		ddata->hold_boot_rst = devm_reset_control_get_optional(dev, "hold_boot");
+		if (IS_ERR(ddata->hold_boot_rst))
+			return dev_err_probe(dev, PTR_ERR(ddata->hold_boot_rst),
+					     "failed to get hold_boot reset\n");
+
+		if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
+			/* Manage the MCU_BOOT using SMC call */
+			err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
+			if (!err) {
+				err = regmap_read(tz.map, tz.reg, &tzen);
+				if (err) {
+					dev_err(dev, "failed to read tzen\n");
+					return err;
+				}
+				ddata->hold_boot_smc = tzen & tz.mask;
+			}
+		}
 
-	if (!ddata->hold_boot_rst && IS_ENABLED(CONFIG_HAVE_ARM_SMCCC)) {
-		/* Manage the MCU_BOOT using SMC call */
-		err = stm32_rproc_get_syscon(np, "st,syscfg-tz", &tz);
-		if (!err) {
-			err = regmap_read(tz.map, tz.reg, &tzen);
+		if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
+			/* Default: hold boot manage it through the syscon controller */
+			err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
+						     &ddata->hold_boot);
 			if (err) {
-				dev_err(dev, "failed to read tzen\n");
+				dev_err(dev, "failed to get hold boot\n");
 				return err;
 			}
-			ddata->hold_boot_smc = tzen & tz.mask;
 		}
-	}
 
-	if (!ddata->hold_boot_rst && !ddata->hold_boot_smc) {
-		/* Default: hold boot manage it through the syscon controller */
-		err = stm32_rproc_get_syscon(np, "st,syscfg-holdboot",
-					     &ddata->hold_boot);
-		if (err) {
-			dev_err(dev, "failed to get hold boot\n");
-			return err;
-		}
+		err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
+		if (err)
+			dev_info(dev, "failed to get pdds\n");
 	}
-
-	err = stm32_rproc_get_syscon(np, "st,syscfg-pdds", &ddata->pdds);
-	if (err)
-		dev_info(dev, "failed to get pdds\n");
-
 	*auto_boot = of_property_read_bool(np, "st,auto-boot");
 
 	/*
@@ -812,6 +839,7 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct stm32_rproc *ddata;
 	struct device_node *np = dev->of_node;
+	struct of_phandle_args tee_phandle = {};
 	const char *fw_name;
 	struct rproc *rproc;
 	unsigned int state;
@@ -826,11 +854,29 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -EINVAL)
 		return ret;
 
-	rproc = devm_rproc_alloc(dev, np->name, &st_rproc_ops, fw_name, sizeof(*ddata));
-	if (!rproc)
+	if (of_property_present(np, "st,rproc-tee")) {
+		ret = of_parse_phandle_with_fixed_args(np, "st,rproc-tee", 1, 0,
+						       &tee_phandle);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to parse st,rproc-tee\n");
+
+		if (!IS_ENABLED(CONFIG_REMOTEPROC_TEE)) {
+			of_node_put(tee_phandle.np);
+			return dev_err_probe(dev, -ENODEV,
+					     "st,rproc-tee requires REMOTEPROC_TEE support\n");
+		}
+	}
+
+	rproc = devm_rproc_alloc(dev, np->name,
+				 tee_phandle.np ? &st_rproc_tee_ops : &st_rproc_ops,
+				 fw_name, sizeof(*ddata));
+	if (!rproc) {
+		of_node_put(tee_phandle.np);
 		return -ENOMEM;
+	}
 
 	ddata = rproc->priv;
+	ddata->tee_phandle = tee_phandle;
 
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -838,6 +884,12 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	if (ret)
 		goto free_rproc;
 
+	if (ddata->tee_phandle.np &&
+	    !of_device_is_available(ddata->tee_phandle.np)) {
+		ret = dev_err_probe(dev, -ENODEV, "st,rproc-tee node is disabled\n");
+		goto free_rproc;
+	}
+
 	ret = stm32_rproc_of_memory_translations(pdev, ddata);
 	if (ret)
 		goto free_rproc;
@@ -846,8 +898,14 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	if (ret)
 		goto free_rproc;
 
-	if (state == M4_STATE_CRUN)
+	if (state == M4_STATE_CRUN) {
+		if (ddata->tee_phandle.np) {
+			dev_err(dev, "TEE support not yet compatible with attached state\n");
+			ret = -EINVAL;
+			goto free_rproc;
+		}
 		rproc->state = RPROC_DETACHED;
+	}
 
 	rproc->has_iommu = false;
 	ddata->workqueue = create_workqueue(dev_name(dev));
@@ -863,7 +921,10 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 	if (ret)
 		goto free_wkq;
 
-	ret = rproc_add(rproc);
+	if (ddata->tee_phandle.np)
+		ret = rproc_tee_register(dev, rproc, &ddata->tee_phandle);
+	else
+		ret = rproc_add(rproc);
 	if (ret)
 		goto free_mb;
 
@@ -880,6 +941,11 @@ static int stm32_rproc_probe(struct platform_device *pdev)
 		dev_pm_clear_wake_irq(dev);
 		device_init_wakeup(dev, false);
 	}
+	if (ddata->tee_phandle.np) {
+		of_node_put(ddata->tee_phandle.np);
+		ddata->tee_phandle.np = NULL;
+	}
+
 	return ret;
 }
 
@@ -888,11 +954,19 @@ static void stm32_rproc_remove(struct platform_device *pdev)
 	struct rproc *rproc = platform_get_drvdata(pdev);
 	struct stm32_rproc *ddata = rproc->priv;
 	struct device *dev = &pdev->dev;
+	struct device_node *tee_np = ddata->tee_phandle.np;
 
 	if (atomic_read(&rproc->power) > 0)
 		rproc_shutdown(rproc);
 
-	rproc_del(rproc);
+	if (tee_np) {
+		ddata->tee_phandle.np = NULL;
+		rproc_tee_unregister(dev, rproc);
+		of_node_put(tee_np);
+	} else {
+		rproc_del(rproc);
+	}
+
 	stm32_rproc_free_mbox(rproc);
 	destroy_workqueue(ddata->workqueue);
 

-- 
2.43.0

