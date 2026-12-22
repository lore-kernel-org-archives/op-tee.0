Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373DE606A31A
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnvPhMn8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeokuX5t
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 89C5944F80
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:39:11 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnvPhMn8;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeokuX5t;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 98C5B5032C
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:18 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UtxO105814
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3Ev26aZTko9Nvwzj6xD+FRdiikMxz457mMKdf/eCdgM=; b=pnvPhMn8ET/3+us1
	UcrKCx5mnpN+4QNP8scp/Up8eB/4SfkC5A6uVLRUyJc46VdIETuA0bjwwU2xRznx
	3sqR9yva+Y62QtmP34/SswQ8WPEym24XE60IB43Fmde+SfLd3afRVHx7xL8tuzMC
	aK9jA3jrXJbkRebvtcu1UV5AsHoU8WVpaHfIrJy+0IN3Amykc2rgVHjHpA2s1Q8J
	ERkC3VYUTPeyhpk5SRsskjmNyPWppkW8IJretEZ4H9TPR6QL9RbtE9HoPsE272ei
	TZMLLkgTUE7OFobWgbhoXEdWOr8UpegEzzpCa7eCbYQZN9wap4vKjDPdNVusE1r8
	4luRSg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t8cru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1b177df04so409879b3a.0
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 22:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921497; x=1798526297; darn=lists.trustedfirmware.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Ev26aZTko9Nvwzj6xD+FRdiikMxz457mMKdf/eCdgM=;
        b=ZeokuX5tiFLsL3tbMDTWGfhI8CuruSH4PhiIl81qYO5R3VTMT2wXcvkY1B1NMYTew/
         Lt4KSL9tKfVGuNq0/3bNKfc65zEtK9r6KchZYs7HGVFLd98avn53GwiIjTwOBDx9JQcI
         Wz7ZfRfkWbU3iza21N90NQUH5OSksyUbrFD0ZP0DPmNadtjFjENZypLh570ehgqEoS1D
         ZtuK5c3FhrRHAc70OoUXT+0k4yz2IqfcYhlNl743w1953FARtBBgMe+3j3trWGyvppZT
         RcUAcH2+uIjSgrNx8S0DWlkaRY5qWtQdXvumRLE9eVHTAmLGny+MG8+aE/AXiA/X/RDA
         8yJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921497; x=1798526297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Ev26aZTko9Nvwzj6xD+FRdiikMxz457mMKdf/eCdgM=;
        b=fl3vrIj51gNhq2zoRB647T/q+hL7aqyYTk7DWP6OuDjBiDcIq9Kt/7OfeotZer1+zh
         tvXjfkfEgFSKjovWvkVk/EnkQE9RcfhcvZOIraC0ibn0PyD5Wvp+vt1AAeUPCDWJqWrI
         QZ5lt+VuoC6zAKoerhpWUtWlCxLV+Phy944wsJfL4wrAoHb0wE7jRzUIag0NggojntCT
         jAAdWNh1uJn78lAIkvErS0QNwLXpR1SwzYTABn+x1gOOY06qHZ/+fXDI5ks/EFVimYTI
         FIiq7GmCFGhXSw8hZsKDsuuJsl+6z6PNsng97AHZ3B1djwghhDcRDivH6C81cfdlHlEd
         aVnw==
X-Forwarded-Encrypted: i=1; AL+hErEAx47fCpK29UgpmXr4qD3KfROv7RxLgEdDpkQgJP5WAckSekS+kGLZ3b02Xu9NPjU9tTeq90M=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uG1Dh2W01s8cnR6fketCMMMKRZIZCfP9Zsf9XD3Q1S/riBR7tsX
	kuFdO2++6GfJOP0ouABZTlIvR/dW0KD+HS+q1EfRdfFq2O1iGRRJTvtVs/kNbTkVB/On4VUDjfh
	gJAPOkOAGi8tHJT/46wDumOYX6gD2VsQUdkqjTMcdqQW0figApgTQfdmG+XNVRHksovnYedH7
X-Gm-Gg: AZFdTZcQlXKnLMCNHPio2P14jTSS8PMlIW94Fd0QQSr+T+/5yRcei7UAlUPEr9X49+3
	wdLcislp/vTGWd0ohe4d4SYCpmd53H+Qo3yJTEGlYrRb0WO5cgKg043bHnFABBswBYE50xaYMED
	EyT9gXuwwFf7DYv8lkv49sKtv2oFI/xyrDac3Z71wf3P8S36mzf7OmlB5p1rSKqmaceEqBpz3+J
	f1zjX/CAzW5zQn3H6RTMzWBKKVrVAJF3LJtOEpCFfU4Ji1fnMlGwBRIkj9sgkaZqrSAYIozf/Tu
	uu0s9Z4UUU/OLWD66fmMyF1OWA0XhrLQdKydGGY90br8icVlOML+/F0YPvmSJAhfnXeRw7OStUc
	HKxo5FNvswwXSgwp9OlLwbAhrUF32Tw2/54Hx1XcbsvNEf/0BrpfSH1NVMAY0vXLCcgk1XDGB4K
	/mjN/noqlNYw==
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr8216605ad.20.1797921496940;
        Mon, 21 Dec 2026 22:38:16 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f77237b45cmr8216465ad.20.1797921496355;
        Mon, 21 Dec 2026 22:38:16 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:16 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:44 +0530
Subject: [PATCH v3 2/3] firmware: qcom: Add a TEE bus based ICE back-end
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ice-migrate-tee-svc-v3-2-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=14661;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=qrVdVeQ3pdwF7Ey7u0561//dtcU8leUk7ZLdsyxesSI=;
 b=tWw/j9+qyLpQcVYgu7Pcis6fwFQe/6iZRZYTZHPwBb4vxaEjhpIWxXkLFECHDGGUn5SX6IAKr
 LvC3GzgctIEBivH8k1uRH7gUfyDHJ3c/Ujg5cvUK2e54vV5VsjlyZDl
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a1ada cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=sQpdbfJrBqkFURjV5EkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: UwxnNNcort8UhQhzMZDnaKXljxtoMVlv
X-Proofpoint-ORIG-GUID: UwxnNNcort8UhQhzMZDnaKXljxtoMVlv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX+pZJ7Zc85LWN
 szfF3EvzirBMrsAwVQLtnl/YlyHRzuHhWX34A4n27ODcWkltatm6kLac8NZHitRqyNY2nMBnegh
 K1sxdl2ZnmS9SaQWjHkzmnMBnuauqGc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX344ZnHEz5HvU
 UXPOtFKSQWDz92g4LGTG1rvgypJyhDq+to35CTULMCU+UkDCtuwasJKBW3rIro5kMCv4RAJCNrw
 59e+CTrZk51iN3nPR4X6/N20ziC8xa+qnixIgDmupjV0QhVbdNOXoqe3euBHehNTWgJdn2oaPdr
 TfZlf9UFw8/mhDtUanEEeKZYinKp/HCHZD8gUScMREZ0656EpxyV7ccIRKBQVetlRZ4mzwFo+nT
 unFFFIG1WKIXtCBFMuO151M5lzhdX1XMyMFkwmh/gS4EtqTfR1bdrCg7bNEBqeu1yhgAPMRHnX8
 c2PtavFsEfdqpLtqNG/GIp1Mqp5hSaZLTf5g83lO0dXx1aVYba0WXL8y/A3D6/ojXmzNtO5hPVR
 Ctj0pGRHAboGm7qf/1Dd38Ud8qumGdCZQvw8YpVjBXRKg+R/tXa0Sr6xw/+NCy4CSFJ1d4/5azN
 GnyNZzegSiyQhkCiaQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	DWL_DNSWL_BLOCKED(0.00)[qualcomm.com:dkim];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-0.941];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	DNSWL_BLOCKED(0.00)[202.46.22.19:received,205.220.180.131:from,209.85.210.198:received];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 98C5B5032C
X-Spamd-Bar: ----
Message-ID-Hash: C35IOIDUHR7BXCF6IWPQQPCYURONSOAZ
X-Message-ID-Hash: C35IOIDUHR7BXCF6IWPQQPCYURONSOAZ
X-MailFrom: harshal.dev@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org, Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/C35IOIDUHR7BXCF6IWPQQPCYURONSOAZ/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for a TEE client driver which forwards calls from the Inline
Crypto Engine (ICE) driver to the OPTEE ICE Pseudo-TA.

The ICE PTA supports both ICE Legacy and Standard modes. In Standard mode
Hardware Key Manager v1 is supported.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 MAINTAINERS                                |   8 +
 drivers/firmware/qcom/Kconfig              |  10 +
 drivers/firmware/qcom/Makefile             |   1 +
 drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
 include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
 5 files changed, 447 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f58a305de664..06dba76996b8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23007,6 +23007,14 @@ F:	Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
 F:	drivers/soc/qcom/ice.c
 F:	include/soc/qcom/ice.h
 
+QUALCOMM INLINE CRYPTO ENGINE TEE SERVICE
+M:	Harshal Dev <harshal.dev@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	drivers/firmware/qcom/qcom_ice_tee.c
+F:	include/linux/firmware/qcom/qcom_ice_tee.h
+
 QUALCOMM INTERCONNECT BWMON DRIVER
 M:	Krzysztof Kozlowski <krzk@kernel.org>
 L:	linux-arm-msm@vger.kernel.org
diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
index 3ad22f8fc3e5..e2b61a9a2a2f 100644
--- a/drivers/firmware/qcom/Kconfig
+++ b/drivers/firmware/qcom/Kconfig
@@ -25,6 +25,16 @@ config QCOM_PAS_TEE
 	  Enable the generic Peripheral Authentication Service (PAS) provided
 	  by the firmware TEE implementation as the backend.
 
+config QCOM_ICE_TEE
+	tristate
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on TEE
+	depends on !CPU_BIG_ENDIAN
+	default m if ARCH_QCOM
+	help
+	  Enable the generic Inline Crypto Engine (ICE) firmware service with
+	  TEE implementation as a backend.
+
 config QCOM_SCM
 	tristate "Qualcomm PAS SCM interface driver" if ARCH_QCOM || COMPILE_TEST
 	select QCOM_PAS
diff --git a/drivers/firmware/qcom/Makefile b/drivers/firmware/qcom/Makefile
index 88ce74d74c3e..5ef64f17e6e5 100644
--- a/drivers/firmware/qcom/Makefile
+++ b/drivers/firmware/qcom/Makefile
@@ -11,3 +11,4 @@ obj-$(CONFIG_QCOM_QSEECOM)	+= qcom_qseecom.o
 obj-$(CONFIG_QCOM_QSEECOM_UEFISECAPP) += qcom_qseecom_uefisecapp.o
 obj-$(CONFIG_QCOM_PAS)		+= qcom_pas.o
 obj-$(CONFIG_QCOM_PAS_TEE)	+= qcom_pas_tee.o
+obj-$(CONFIG_QCOM_ICE_TEE)     += qcom_ice_tee.o
diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom/qcom_ice_tee.c
new file mode 100644
index 000000000000..ef71dca58833
--- /dev/null
+++ b/drivers/firmware/qcom/qcom_ice_tee.c
@@ -0,0 +1,396 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <linux/tee_core.h>
+#include <linux/uuid.h>
+
+#include <linux/firmware/qcom/qcom_ice_tee.h>
+
+#define PTA_QCOM_ICE_INVALIDATE_KEY		0
+#define PTA_QCOM_ICE_SET_CONFIG_KEY		1
+#define PTA_QCOM_ICE_GENERATE_KEY		2
+#define PTA_QCOM_ICE_IMPORT_KEY			3
+#define PTA_QCOM_ICE_EXPORT_KEY			4
+#define PTA_QCOM_ICE_GET_RAW_SECRET		5
+#define PTA_QCOM_ICE_HAS_WRAPPED_KEY_SUPPORT	6
+
+#define TEE_NUM_PARAMS				4
+
+struct qcom_ice_tee {
+	struct device *dev;
+	struct tee_context *ctx;
+	u32 session_id;
+};
+
+static struct qcom_ice_tee *__ice_tee;
+
+int qcom_ice_tee_invalidate_key(u32 index)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_INVALIDATE_KEY,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = {
+		[0] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
+			.u.value.a = index,
+			.u.value.b = 0,
+		}
+	};
+	int ret;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0)
+		ret = ret ?: -EINVAL;
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_invalidate_key);
+
+int qcom_ice_tee_set_key(u32 index, const u8 *key, u32 key_size,
+			 enum qcom_ice_cipher cipher, u32 data_unit_size)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_SET_CONFIG_KEY,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = {
+		[0] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
+			.u.value.a = index,
+			.u.value.b = cipher,
+		},
+		[1] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
+			.u.value.a = data_unit_size,
+		},
+		[2] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
+		}
+	};
+	struct tee_shm *key_shm;
+	u8 *key_buf;
+	int ret;
+
+	key_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, key_size);
+	if (IS_ERR(key_shm))
+		return PTR_ERR(key_shm);
+
+	key_buf = tee_shm_get_va(key_shm, 0);
+	if (IS_ERR(key_buf)) {
+		ret = PTR_ERR(key_buf);
+		goto exit;
+	}
+
+	memcpy(key_buf, key, key_size);
+	param[2].u.memref.shm = key_shm;
+	param[2].u.memref.size = key_size;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	memzero_explicit(key_buf, key_size);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE set_key failed, idx=%u, ret=%d, err=0x%x\n",
+			index, ret, inv_arg.ret);
+		ret = ret ?: -EINVAL;
+	}
+exit:
+	tee_shm_free(key_shm);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_set_key);
+
+int qcom_ice_tee_generate_key(u8 *lt_key, size_t lt_key_size)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_GENERATE_KEY,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = { };
+	struct tee_shm *key_shm;
+	u8 *buf;
+	size_t out_size;
+	int ret;
+
+	key_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, lt_key_size);
+	if (IS_ERR(key_shm))
+		return PTR_ERR(key_shm);
+
+	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
+	param[0].u.memref.shm = key_shm;
+	param[0].u.memref.shm_offs = 0;
+	param[0].u.memref.size = lt_key_size;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE generate_key failed, ret=%d, err=0x%x\n",
+			ret, inv_arg.ret);
+		ret = ret ?: -EINVAL;
+		goto exit;
+	}
+
+	buf = tee_shm_get_va(key_shm, 0);
+	if (IS_ERR(buf)) {
+		ret = PTR_ERR(buf);
+		goto exit;
+	}
+
+	out_size = param[0].u.memref.size;
+	if (out_size != lt_key_size) {
+		ret = -EINVAL;
+		goto clear;
+	}
+
+	memcpy(lt_key, buf, out_size);
+clear:
+	memzero_explicit(buf, lt_key_size);
+exit:
+	tee_shm_free(key_shm);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_generate_key);
+
+static int qcom_ice_tee_wrapped_key_call(u32 cmd, const u8 *in, size_t in_size,
+					 u8 *out, size_t out_size)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = cmd,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = { };
+	struct tee_shm *in_shm = NULL;
+	struct tee_shm *out_shm = NULL;
+	size_t out_buf_size;
+	u8 *in_buf;
+	u8 *out_buf;
+	int ret;
+
+	if (in && in_size) {
+		in_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, in_size);
+		if (IS_ERR(in_shm))
+			return PTR_ERR(in_shm);
+
+		in_buf = tee_shm_get_va(in_shm, 0);
+		if (IS_ERR(in_buf)) {
+			ret = PTR_ERR(in_buf);
+			goto exit;
+		}
+		memcpy(in_buf, in, in_size);
+
+		param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT;
+		param[0].u.memref.shm = in_shm;
+		param[0].u.memref.size = in_size;
+	}
+
+	if (out && out_size) {
+		out_shm = tee_shm_alloc_kernel_buf(__ice_tee->ctx, out_size);
+		if (IS_ERR(out_shm)) {
+			ret = PTR_ERR(out_shm);
+			goto exit;
+		}
+
+		param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
+		param[1].u.memref.shm = out_shm;
+		param[1].u.memref.size = out_size;
+	}
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE cmd %u failed, ret=%d, err=0x%x\n",
+			cmd, ret, inv_arg.ret);
+		ret = ret ?: -EINVAL;
+		goto exit;
+	}
+
+	if (out && out_size) {
+		out_buf_size = param[1].u.memref.size;
+		if (out_size != out_buf_size) {
+			ret = -EINVAL;
+			goto exit;
+		}
+
+		out_buf = tee_shm_get_va(out_shm, 0);
+		if (IS_ERR(out_buf)) {
+			ret = PTR_ERR(out_buf);
+			goto exit;
+		}
+		memcpy(out, out_buf, out_buf_size);
+	}
+exit:
+	if (in_shm && !IS_ERR(in_shm)) {
+		if (in_buf && !IS_ERR(in_buf))
+			memzero_explicit(in_buf, in_size);
+		tee_shm_free(in_shm);
+	}
+	if (out_shm && !IS_ERR(out_shm)) {
+		if (out_buf && !IS_ERR(out_buf))
+			memzero_explicit(out_buf, out_size);
+		tee_shm_free(out_shm);
+	}
+
+	return ret;
+}
+
+int qcom_ice_tee_import_key(const u8 *raw_key, size_t raw_key_size,
+			    u8 *lt_key, size_t lt_key_size)
+{
+	return qcom_ice_tee_wrapped_key_call(PTA_QCOM_ICE_IMPORT_KEY,
+					     raw_key, raw_key_size,
+					     lt_key, lt_key_size);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_import_key);
+
+int qcom_ice_tee_prepare_key(const u8 *lt_key, size_t lt_key_size,
+			     u8 *eph_key, size_t eph_key_size)
+{
+	return qcom_ice_tee_wrapped_key_call(PTA_QCOM_ICE_EXPORT_KEY,
+					     lt_key, lt_key_size,
+					     eph_key, eph_key_size);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_prepare_key);
+
+int qcom_ice_tee_derive_sw_secret(const u8 *eph_key, size_t eph_key_size,
+				  u8 *sw_secret, size_t sw_secret_size)
+{
+	return qcom_ice_tee_wrapped_key_call(PTA_QCOM_ICE_GET_RAW_SECRET,
+					     eph_key, eph_key_size,
+					     sw_secret, sw_secret_size);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_derive_sw_secret);
+
+bool qcom_ice_tee_has_wrapped_key_support(void)
+{
+	struct tee_ioctl_invoke_arg inv_arg = {
+		.func = PTA_QCOM_ICE_HAS_WRAPPED_KEY_SUPPORT,
+		.session = __ice_tee->session_id,
+		.num_params = TEE_NUM_PARAMS,
+	};
+	struct tee_param param[TEE_NUM_PARAMS] = {
+		[0] = {
+			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT,
+			.u.value.a = 0,
+		}
+	};
+	int ret;
+	bool has_support = false;
+
+	ret = tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
+	if (ret < 0 || inv_arg.ret != 0) {
+		dev_err(__ice_tee->dev,
+			"ICE wrapped_key_support failed, ret=%d, err=0x%x\n",
+			ret, inv_arg.ret);
+		goto exit;
+	}
+
+	has_support = param[0].u.value.a;
+exit:
+	return has_support;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_has_wrapped_key_support);
+
+bool qcom_ice_tee_svc_available(void)
+{
+	/* Paired with smp_store_release() in qcom_ice_tee_probe */
+	return !!smp_load_acquire(&__ice_tee);
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_svc_available);
+
+static int optee_ctx_match(struct tee_ioctl_version_data *ver, const void *data)
+{
+	return ver->impl_id == TEE_IMPL_ID_OPTEE;
+}
+
+bool qcom_ice_tee_is_available(void)
+{
+	struct tee_device *tee = tee_find_device(optee_ctx_match);
+
+	if (tee) {
+		put_device(&tee->dev);
+		return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(qcom_ice_tee_is_available);
+
+static int qcom_ice_tee_probe(struct tee_client_device *teedev)
+{
+	struct qcom_ice_tee *ice_tee;
+	struct tee_ioctl_open_session_arg sess_arg = {
+		.clnt_login = TEE_IOCTL_LOGIN_REE_KERNEL,
+	};
+	int ret;
+
+	ice_tee = devm_kzalloc(&teedev->dev, sizeof(*ice_tee), GFP_KERNEL);
+	if (!ice_tee)
+		return -ENOMEM;
+
+	ice_tee->dev = &teedev->dev;
+	ice_tee->ctx = tee_client_open_context(NULL, optee_ctx_match, NULL,
+					       NULL);
+	if (IS_ERR(ice_tee->ctx))
+		return -ENODEV;
+
+	export_uuid(sess_arg.uuid, &teedev->id.uuid);
+	ret = tee_client_open_session(ice_tee->ctx, &sess_arg, NULL);
+	if (ret < 0 || sess_arg.ret != 0) {
+		dev_err(ice_tee->dev,
+			"tee_client_open_session failed, ret=%d, err=0x%x\n",
+			ret, sess_arg.ret);
+		ret = ret ?: -EINVAL;
+		goto err_sess;
+	}
+
+	ice_tee->session_id = sess_arg.session;
+	/*
+	 * Paired with smp_load_acquire() in qcom_ice_tee_svc_available().
+	 *
+	 * This informs that OPTEE supports an ICE service which is now ready to
+	 * accept user calls.
+	 */
+	smp_store_release(&__ice_tee, ice_tee);
+
+	return 0;
+
+err_sess:
+	tee_client_close_context(ice_tee->ctx);
+	return ret;
+}
+
+static void qcom_ice_tee_remove(struct tee_client_device *teedev)
+{
+	tee_client_close_session(__ice_tee->ctx, __ice_tee->session_id);
+	tee_client_close_context(__ice_tee->ctx);
+}
+
+static const struct tee_client_device_id qcom_ice_tee_id_table[] = {
+	{UUID_INIT(0x29e87b9e, 0x012a, 0x4878,
+		   0xa1, 0xe1, 0xa1, 0xb9, 0x0a, 0x21, 0x5b, 0x16)},
+	{}
+};
+MODULE_DEVICE_TABLE(tee, qcom_ice_tee_id_table);
+
+static struct tee_client_driver qcom_ice_tee_driver = {
+	.probe		= qcom_ice_tee_probe,
+	.remove		= qcom_ice_tee_remove,
+	.id_table	= qcom_ice_tee_id_table,
+	.driver		= {
+		.name = "qcom-ice-tee",
+	},
+};
+
+module_tee_client_driver(qcom_ice_tee_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Qualcomm ICE TEE driver");
diff --git a/include/linux/firmware/qcom/qcom_ice_tee.h b/include/linux/firmware/qcom/qcom_ice_tee.h
new file mode 100644
index 000000000000..08afa23eb9d0
--- /dev/null
+++ b/include/linux/firmware/qcom/qcom_ice_tee.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QCOM_ICE_TEE_H__
+#define __QCOM_ICE_TEE_H__
+
+#include <linux/types.h>
+
+enum qcom_ice_cipher {
+	QCOM_ICE_CIPHER_AES_128_XTS = 0,
+	QCOM_ICE_CIPHER_AES_128_CBC = 1,
+	QCOM_ICE_CIPHER_AES_256_XTS = 3,
+	QCOM_ICE_CIPHER_AES_256_CBC = 4,
+};
+
+int qcom_ice_tee_invalidate_key(u32 index);
+int qcom_ice_tee_set_key(u32 index, const u8 *key, u32 key_size,
+			 enum qcom_ice_cipher cipher, u32 data_unit_size);
+int qcom_ice_tee_generate_key(u8 *lt_key, size_t lt_key_size);
+int qcom_ice_tee_import_key(const u8 *raw_key, size_t raw_key_size,
+			    u8 *lt_key, size_t lt_key_size);
+int qcom_ice_tee_prepare_key(const u8 *lt_key, size_t lt_key_size,
+			     u8 *eph_key, size_t eph_key_size);
+int qcom_ice_tee_derive_sw_secret(const u8 *eph_key, size_t eph_key_size,
+				  u8 *sw_secret, size_t sw_secret_size);
+bool qcom_ice_tee_has_wrapped_key_support(void);
+bool qcom_ice_tee_svc_available(void);
+bool qcom_ice_tee_is_available(void);
+
+#endif /* __QCOM_ICE_TEE_H__ */

-- 
2.34.1

