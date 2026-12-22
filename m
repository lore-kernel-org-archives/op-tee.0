Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F064D606A31A
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpyGaqHp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSSq2oBT
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 470B74D9CC
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:39:48 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpyGaqHp;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSSq2oBT;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6107E44F80
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:24 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Uwml1144788
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=; b=mpyGaqHpXdf6pzFQ
	P4o6lvty07LZcyIGGEObvHdtwS9bVqWz5FDEaitAp8N+T61J1VHpWqhTKxtT3buo
	dERVt5qIO0AdvfiIR4UQ14/i4KrKit+11Bl2r/ZpGoXLgKkQ1t4/TfvlSBx7VtVu
	BBi+FxvWsB6CTQjUswiuOfFGEqz8WzXgKw2yUAF1Me5sRqtO9GT15Ele5+o+EpJK
	MnwFRix3gEiCaqg8hV29KxLsyTaDATEBpcdZBVn/o3x1uE8CBjJA37FmGcXJg5NJ
	4TH7WZFIzbg1C1Z3By3ZMlUMnEv2V7MqUImlIe1KGGt5vgt9n24XSCb//oeSgqqd
	+xnhWw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnhgt0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:23 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f747a69ac6so4470185ad.0
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 22:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921502; x=1798526302; darn=lists.trustedfirmware.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
        b=fSSq2oBTy+cn2I6cYNxdRvJkSXpjjEzlxVRppWqAqrXoj5gi3nbvKT4nPPgZk8pbv5
         N7ogvT3pyKwAjzSlUpb07VQFSOugct+B3FZVSHsKh6T/baBQgM3wL4noMz5SqWRf23iV
         QVr75PhZEee/EEUrDyp8FVu7h4BnE96B4YYIhmjaIBdtA7Rb8L9XE+GD9q1beaa2KxF7
         +g1AOA6L+9qeSvngXHQ+q6RtnuMOgHV6jUIG23NAk+gB+z0spf3ilf2B+vZzQOnnQDEf
         AWj8FzTQ7Ns2ewGmJOoJcJ02roIKk8LA9ZAWYYgLhMSV5spe+vXT5xMrtWIqMi9OYR/h
         LWzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921503; x=1798526303;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
        b=ZYiGnUw5snlchbELhg2+sa2JxOvn7PS72U4Gq4KayxoQoIaeKVVuIkjPyUCfbpNnnw
         JiDEWvs/zGssoH7Tou79QOOqrEUnsj5iPSFkyvZQLWhSsVU9Gk17reuiSMG+p9vu3WGT
         EBB+YHdEP01vfx7Pe2wzi6H8VLNUk/sQutXCZWm8b3aKxS4SmlKjYUUhwyiarm93P/CL
         MNs1FpOxy60oZeozVuFKA/c3KbrEktlujRdhml9Gds1qU1NBz7pyV/mCFfbcpYw/mpD8
         ljlqNq/rB5y9QlFSz4tLrLCnNHTSoTEatNIwcRdUHKGZ81DZuAi6yUSyjSfrlcSRHxmA
         bH3w==
X-Forwarded-Encrypted: i=1; AL+hErFpEIR5oAMPWODiCkMpaHCvb89MNEW08/FnXOTc4InL6Gd1Sh9P3X3NmmCtCGaIy7A2nMrS+ag=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uEGK3c804g9XcdSYorSN+gMjK6o6qf5aJa/nW1bOzaXuM+PL4u6
	kEY1rAsVQ8upKTPenBOfvGClmvNLeevTfibmt9fo35bdxyPeYWIC6An1TlvHni+a9lBmQq4nlCO
	L1mcpmZR/Xqq3n3m5wB+Zupbq5oYr/zyX2/giE1LbIWGYS+s7oS31beY9heVsAsd5kaZ0GFQn
X-Gm-Gg: AZFdTZeo0+Au6R6qeeCrg0bPT2+wtnSKUMJQ0s6Y1YcwQhqnqg8RYbqve75BYwEwEAm
	h0bvid4Arr6UTTX2YSieADiWb4jgle4ngC02jN2nP5DrN03h936xK0XHrJnvIZy3Xc3B2BV6MPp
	7mGCZK9i3o5YuuqcWwXVr+pxFg3myjc2imPfcXkIiZE0zTw2jiQ1CvZCJ+YBrbcZlAuvUDwyuzA
	Fo/8Wig4K00EjFQnrMKT20YTYjHRMHFap3zQu2qYnaTKYXTx0sWW14DEB+5JsQohLmvFUIfSQ3M
	TzOx5xp7Q/bMpb3gqgAlRzVpw5jy4SPbR+78xm0A/F/gKFMD4KJK3AIKYaVR1xL2BFU2/JGVaHU
	DzzaKRHS+1f1Df4vKEh6RLo/m2XUis76OsYJfW8/5MPpJrVthmUxK+oVNcj9qZt2NP3VgjTeSw0
	mNV1w0TgTHtQ==
X-Received: by 2002:a17:903:22c1:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f772385ad3mr10730615ad.50.1797921502344;
        Mon, 21 Dec 2026 22:38:22 -0800 (PST)
X-Received: by 2002:a17:903:22c1:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f772385ad3mr10730335ad.50.1797921501712;
        Mon, 21 Dec 2026 22:38:21 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:21 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:45 +0530
Subject: [PATCH v3 3/3] soc: qcom: ice: Migrate to the TZ agnostic ICE APIs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ice-migrate-tee-svc-v3-3-223c4c4d630b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=9537;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=EjlceSuqD04/5eSxqqxz+Sub88LKRhu2ei/Qfb8injc=;
 b=cloyv9NCUh4ZE0rWkBRwJCW2P0/BlK5JozLFKfjCsqhNnsvguI9OhX2eeJv49qQwKBRO5UAh4
 IQB/I9csU4MB1h7We71BPsKyp4NZ9PuThtiaZOxknAVVtH3raseoqiu
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-ORIG-GUID: QxTShDu5rKf_R8aIJy-VytcmKODirIJ2
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a1adf cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=JszxondIUhNLW8R8cdcA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXxsXcsJNW4wDC
 IbTLM6JJoxfIprl3yhCqhCcYSzhM4SaLyj9rt/Kn5yw2ymg0F4MxdhjWJEAnDL8lrlhx/My1dch
 +Djdv91IhaaiOQ7feoQQYW8fmDEZOw4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX42byZkuIBWNs
 zVXZiyxX+JmxuCzlECCfG4u5ZrVIk7+1ta4rhP04666dBgbvuGK5gZyS+ZG6vnYQDm5o4qCLSqj
 EqPe9JZJ7uxeJ6qvm0yo1LObPy/4aOTfDTlNWhBAJI96cxLp0zVBTtCKYs4P0v/Sb+QHe5vPbhU
 NfLs3uWWosfQqaLGNJSZ55lCrylcYu9p41OF55uGFK+DSfAJ6n9Bi1gcsD1AmX37/7gvImTb2qh
 39WXSy729AlMttyKxP3dRpAetOmWuUn1xYYfxB7LnY5FOMFF/K+dA5sXTE9sn8nvCTBOX7fyJpr
 u5BnKIekth9Nxl8f424v2L4Asnp/uYevBY2MArZ5fytpQJroCwdXuyNCucJDHotYpOxOsvyr82Y
 FK1pOdE5nb7ivWX8nzcof/OhsOdY7gmO2xtPRw3WIOppzwSxjCzYTsuH8w8grlj5mC1T0b1WW0F
 yXtivuphYzMMgmDLW9g==
X-Proofpoint-GUID: QxTShDu5rKf_R8aIJy-VytcmKODirIJ2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.10 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	RCPT_COUNT_TWELVE(0.00)[16];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[qualcomm.com:dkim];
	NEURAL_HAM(-0.00)[-0.960];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.214.200:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DNSWL_BLOCKED(0.00)[202.46.22.19:received];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 6107E44F80
X-Spamd-Bar: ----
Message-ID-Hash: A4D3MSW4KEJKXGKW7KWHAFDAV6DOSN77
X-Message-ID-Hash: A4D3MSW4KEJKXGKW7KWHAFDAV6DOSN77
X-MailFrom: harshal.dev@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org, Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/A4D3MSW4KEJKXGKW7KWHAFDAV6DOSN77/>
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

Migrate the Inline Crypto Engine (ICE) driver to the TZ agnostic ICE APIs
which re-directs calls from the driver to either the SCM or the TEE bus
based back-end driver at runtime.

This makes the ICE driver agnostic of the TEE firmware (QTEE or OPTEE)
running on the Qualcomm platform.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/soc/qcom/Kconfig |   1 +
 drivers/soc/qcom/ice.c   | 142 ++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 122 insertions(+), 21 deletions(-)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index 535c8619197b..8dc75c252f52 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -296,6 +296,7 @@ endif
 config QCOM_INLINE_CRYPTO_ENGINE
 	tristate
 	select QCOM_SCM
+	select QCOM_ICE_TEE
 
 config QCOM_KRYO_L2_ACCESSORS
 	bool
diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index e256595b9826..2d6262e7b87c 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -19,6 +19,7 @@
 #include <linux/xarray.h>
 
 #include <linux/firmware/qcom/qcom_scm.h>
+#include <linux/firmware/qcom/qcom_ice_tee.h>
 
 #include <soc/qcom/ice.h>
 
@@ -104,6 +105,11 @@ module_param_named(use_wrapped_keys, qcom_ice_use_wrapped_keys, bool, 0660);
 MODULE_PARM_DESC(use_wrapped_keys,
 		 "Support wrapped keys instead of raw keys, if available on the platform");
 
+enum qcom_ice_tz_intf {
+	ICE_TZ_SCM_INTERFACE = 0,
+	ICE_TZ_TEE_INTERFACE = 1,
+};
+
 struct qcom_ice {
 	struct device *dev;
 	void __iomem *base;
@@ -113,11 +119,104 @@ struct qcom_ice {
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
+	enum qcom_ice_tz_intf tz_intf;
 };
 
 static DEFINE_XARRAY(ice_handles);
 static DEFINE_MUTEX(ice_mutex);
 
+static bool qcom_ice_tz_is_available(void)
+{
+	return (qcom_scm_is_available() || qcom_ice_tee_is_available());
+}
+
+static bool qcom_ice_tz_svc_is_available(void)
+{
+	return (qcom_scm_ice_available() || qcom_ice_tee_svc_available());
+}
+
+static enum qcom_ice_tz_intf qcom_ice_get_tz_intf(void)
+{
+	if (qcom_ice_tee_is_available())
+		return ICE_TZ_TEE_INTERFACE;
+	else
+		return ICE_TZ_SCM_INTERFACE;
+}
+
+static int qcom_ice_tz_invalidate_key(struct qcom_ice *ice, u32 index)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_ice_invalidate_key(index);
+
+	return qcom_ice_tee_invalidate_key(index);
+}
+
+static int qcom_ice_tz_set_key(struct qcom_ice *ice, u32 index, const u8 *key,
+			       u32 key_size, enum qcom_ice_cipher cipher,
+			       u32 data_unit_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_ice_set_key(index, key, key_size,
+					    (enum qcom_scm_ice_cipher)cipher,
+					     data_unit_size);
+
+	return qcom_ice_tee_set_key(index, key, key_size, cipher,
+				    data_unit_size);
+}
+
+static bool qcom_ice_tz_has_wrapped_key_support(struct qcom_ice *ice)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_has_wrapped_key_support();
+
+	return qcom_ice_tee_has_wrapped_key_support();
+}
+
+static int qcom_ice_tz_derive_sw_secret(struct qcom_ice *ice, const u8 *eph_key,
+					size_t eph_key_size, u8 *sw_secret,
+					size_t sw_secret_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_derive_sw_secret(eph_key, eph_key_size,
+						 sw_secret, sw_secret_size);
+
+	return qcom_ice_tee_derive_sw_secret(eph_key, eph_key_size, sw_secret,
+					     sw_secret_size);
+}
+
+static int qcom_ice_tz_generate_key(struct qcom_ice *ice, u8 *lt_key,
+				    size_t lt_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_generate_ice_key(lt_key, lt_key_size);
+
+	return qcom_ice_tee_generate_key(lt_key, lt_key_size);
+}
+
+static int qcom_ice_tz_prepare_key(struct qcom_ice *ice, const u8 *lt_key,
+				   size_t lt_key_size, u8 *eph_key,
+				   size_t eph_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_prepare_ice_key(lt_key, lt_key_size,
+						eph_key, eph_key_size);
+
+	return qcom_ice_tee_prepare_key(lt_key, lt_key_size,
+					eph_key, eph_key_size);
+}
+
+static int qcom_ice_tz_import_key(struct qcom_ice *ice, const u8 *raw_key,
+				  size_t raw_key_size, u8 *lt_key,
+				  size_t lt_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_import_ice_key(raw_key, raw_key_size,
+					       lt_key, lt_key_size);
+
+	return qcom_ice_tee_import_key(raw_key, raw_key_size,
+				       lt_key, lt_key_size);
+}
+
 static bool qcom_ice_check_supported(struct qcom_ice *ice)
 {
 	u32 regval = qcom_ice_readl(ice, QCOM_ICE_REG_VERSION);
@@ -176,7 +275,7 @@ static bool qcom_ice_check_supported(struct qcom_ice *ice)
 	 * advertise support for raw keys or wrapped keys, HWKM cannot be used
 	 * unconditionally.  A module parameter is used to opt into using it.
 	 */
-	if (ice->hwkm_version && qcom_scm_has_wrapped_key_support()) {
+	if (ice->hwkm_version && qcom_ice_tz_has_wrapped_key_support(ice)) {
 		if (qcom_ice_use_wrapped_keys) {
 			dev_info(dev, "Using HWKM. Supporting wrapped keys only.\n");
 			ice->use_hwkm = true;
@@ -352,7 +451,7 @@ static int qcom_ice_program_wrapped_key(struct qcom_ice *ice, unsigned int slot,
 	struct device *dev = ice->dev;
 	union crypto_cfg cfg = {
 		.dusize = bkey->crypto_cfg.data_unit_size / 512,
-		.capidx = QCOM_SCM_ICE_CIPHER_AES_256_XTS,
+		.capidx = QCOM_ICE_CIPHER_AES_256_XTS,
 		.cfge = QCOM_ICE_HWKM_CFG_ENABLE_VAL,
 	};
 	int err;
@@ -370,11 +469,11 @@ static int qcom_ice_program_wrapped_key(struct qcom_ice *ice, unsigned int slot,
 	qcom_ice_writel(ice, 0x0, QCOM_ICE_REG_CRYPTOCFG(slot));
 
 	/* Call into TrustZone to program the wrapped key using HWKM. */
-	err = qcom_scm_ice_set_key(translate_hwkm_slot(ice, slot), bkey->bytes,
-				   bkey->size, cfg.capidx, cfg.dusize);
+	err = qcom_ice_tz_set_key(ice, translate_hwkm_slot(ice, slot),
+				  bkey->bytes, bkey->size, cfg.capidx, cfg.dusize);
 	if (err) {
 		dev_err_ratelimited(dev,
-				    "qcom_scm_ice_set_key failed; err=%d, slot=%u\n",
+				    "qcom_ice_tz_set_key failed; err=%d, slot=%u\n",
 				    err, slot);
 		return err;
 	}
@@ -422,9 +521,9 @@ int qcom_ice_program_key(struct qcom_ice *ice, unsigned int slot,
 	for (i = 0; i < ARRAY_SIZE(key.words); i++)
 		__cpu_to_be32s(&key.words[i]);
 
-	err = qcom_scm_ice_set_key(slot, key.bytes, AES_256_XTS_KEY_SIZE,
-				   QCOM_SCM_ICE_CIPHER_AES_256_XTS,
-				   blk_key->crypto_cfg.data_unit_size / 512);
+	err = qcom_ice_tz_set_key(ice, slot, key.bytes, AES_256_XTS_KEY_SIZE,
+				  QCOM_ICE_CIPHER_AES_256_XTS,
+				  blk_key->crypto_cfg.data_unit_size / 512);
 
 	memzero_explicit(&key, sizeof(key));
 
@@ -436,7 +535,7 @@ int qcom_ice_evict_key(struct qcom_ice *ice, int slot)
 {
 	if (ice->hwkm_init_complete)
 		slot = translate_hwkm_slot(ice, slot);
-	return qcom_scm_ice_invalidate_key(slot);
+	return qcom_ice_tz_invalidate_key(ice, slot);
 }
 EXPORT_SYMBOL_GPL(qcom_ice_evict_key);
 
@@ -473,9 +572,9 @@ int qcom_ice_derive_sw_secret(struct qcom_ice *ice,
 			      const u8 *eph_key, size_t eph_key_size,
 			      u8 sw_secret[BLK_CRYPTO_SW_SECRET_SIZE])
 {
-	int err = qcom_scm_derive_sw_secret(eph_key, eph_key_size,
-					    sw_secret,
-					    BLK_CRYPTO_SW_SECRET_SIZE);
+	int err = qcom_ice_tz_derive_sw_secret(ice, eph_key, eph_key_size,
+					       sw_secret,
+					       BLK_CRYPTO_SW_SECRET_SIZE);
 	if (err == -EIO || err == -EINVAL)
 		err = -EBADMSG; /* probably invalid key */
 	return err;
@@ -496,8 +595,8 @@ int qcom_ice_generate_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_generate_ice_key(lt_key,
-					QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_generate_key(ice, lt_key,
+				       QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err)
 		return err;
 
@@ -523,8 +622,8 @@ int qcom_ice_prepare_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_prepare_ice_key(lt_key, lt_key_size,
-				       eph_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_prepare_key(ice, lt_key, lt_key_size,
+				      eph_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err == -EIO || err == -EINVAL)
 		err = -EBADMSG; /* probably invalid key */
 	if (err)
@@ -551,8 +650,8 @@ int qcom_ice_import_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_import_ice_key(raw_key, raw_key_size,
-				      lt_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_import_key(ice, raw_key, raw_key_size,
+				     lt_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err)
 		return err;
 
@@ -565,11 +664,11 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 {
 	struct qcom_ice *engine;
 
-	if (!qcom_scm_is_available())
+	if (!qcom_ice_tz_is_available())
 		return ERR_PTR(-EPROBE_DEFER);
 
-	if (!qcom_scm_ice_available()) {
-		dev_warn(dev, "ICE SCM interface not found\n");
+	if (!qcom_ice_tz_svc_is_available()) {
+		dev_warn(dev, "ICE firmware service interface not found\n");
 		return ERR_PTR(-EOPNOTSUPP);
 	}
 
@@ -579,6 +678,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 
 	engine->dev = dev;
 	engine->base = base;
+	engine->tz_intf = qcom_ice_get_tz_intf();
 
 	/*
 	 * Legacy DT binding uses different clk names for each consumer,

-- 
2.34.1

