Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41210606A31A
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jU+qbncg
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id A42C145526
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:42 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jU+qbncg;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5062C5032C
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:13 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VC1m3700098
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=; b=jGQbSh3hJq6vsDcN
	VXnGIiN5LYDJ75v6XetSzJzhVa5bfrGXuzncvNrhlJcaXi4CcNe/q7ZMU2+Mu5ZO
	IJOZDqb6I2JIDlPZqgpbX9AP+7ls4xIYvmci0GGqOQzv344SkGYKJzGe5d7IpW4b
	slZMy7j6HJoBwCkI2FtAaMrIZP6zOKWZ0oekHFcoP4duI1DHoZJ7HfC5PQOzgTRp
	yzRAYra9nz85aHzdg2l9aCeF1JOWj5fzCB6dwPDG1RjFs92iHiJAcmVD+MFhliRE
	py1vlufWsxv+wuiAXxMDuyL4OCXgch2z4XMWwQx1etJfsFZ1Yq2ZkFWW5rMogAp0
	25jC+A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pk2q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:12 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f712ccdbd2so4648315ad.0
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 22:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921491; x=1798526291; darn=lists.trustedfirmware.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=jU+qbncgFDtVF3Oj4HXvyjfEEEYnyYaIz5MtNjE86gb0cysJFfm2zjjDGXxQcyvYnB
         9odcg91F581iDXcre7nX1A9vavQ90QRe2vZ3EEVcxaxEW1maHkLU+DY+wrChN1lNANBH
         XJ/O5MJr1HKkLmHbnG5WzWUyYCsQZDbp77Hih6Y/V9IRLJi/5ZNVP2Qe1CS+Y4S/LIm9
         DqMfoHP6IeDCRX/LzD4zu8H5PN/F6s+1G9zCWtNZevrn4Dz45C51tSI7F+EcsavQayGo
         veRfwEN0IHokaQlFwI+buBRLqnffQQ797mcZ41zLQ9FlJak8N3HVxnffyfyYUILjWwml
         W5HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921491; x=1798526291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=fC1ahIP4gv2F38gai/pUKTU7Mm29fBI2IOyXjOi6uZ6z6roexYaoixurJ1yvTBf92A
         m6A1UDQOTzJtsIWJhvEXUHv0/C6L/IDb/+F0V30PVXHegK5x2YkB0cAilKEjOijwyfsC
         c3n5WySICAgaS8TwXNDhCIm6mwrrLgneK53dMBVTz3b0Nnd5jnlwzR5uTjTJwZWGehJ9
         YXpMP9nknU76MLp/q5PXkYq115X7AiuczfKx2VGN0xRFRTreDT/20NRukwwQ8fEBb2PJ
         /dgttTgyf42VYkF4it5AG+v9FyxEq1JgrHkcd395pr9XTIugoc7mYL7lYH/JRxS39LeL
         0G6Q==
X-Forwarded-Encrypted: i=1; AL+hErGYE2TlxKjpNj3dE6HFiav6ItwmpTtcsZWHKLXUcEV3cFZeWnXOtPmq3YL1c38MJzls+lGo1qU=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uE8TW3Cdkj1OpNIsmbizgT+DUjYaSgAZAT+L4MZt1cMgu3ILOzj
	05s3wBFDpPpcaUQVxTih3U6GYfouY4uwBfCTIUEWUcsmzNt0TXuOxlPXCb/oS4Mn9rDv7fk2rN4
	45JS5stdaokUAGhBL3MU5T9Q7bwTQe0MWIHOakCmZn/p6mHsaJdv9HYl+t4gJwt4Qap2tjgwl
X-Gm-Gg: AZFdTZfJz3CB9cmhsUMu6wLPevZz9ygdUwphEK4qDVeUvRuTMolhrsuWqTdFIPjDCOl
	cMqCQIaQLrBaQ8Lg6x8ZO2bP1IUzZEO9GcKUHhujfhYY0CgkMTO5eJ99KysQpMMRQyy5m69BfjR
	rztL7Brvnm+pmnUOdkb+5mBTw0gZY+8qS5N8aUe++m13rfSbO9GuSjAByO28H0mx/BAgeOJAG63
	6wHcDV7/+2yaVsEX7rwzmAYZTwsVf4vJY7Zw1LKGyz+UtPB+pVQDSlBKXl23h50c3ID9Clz5t9d
	wQRR7K84yCrzlLdV79nk6VGVTSQZgyPwrWAspYkVsfqEiHZBnO9crdk2GlxXhrwwctAT0inqBlQ
	u7V+lHsnJKhA4mXtdHVeDwTMz16ZzmG6PQyLu5CVyMHZ4Ct+8Rj9VVQRZ07YUnbmw0gMBEjhc5E
	p93VHQDyx2sw==
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439565ad.32.1797921491480;
        Mon, 21 Dec 2026 22:38:11 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439235ad.32.1797921490957;
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:43 +0530
Subject: [PATCH v3 1/3] drivers: tee: Add tee_find_device() to check for a
 TEE dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=2261;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=h0KjNoWhKFdMAJLrCv1zyLh/gWaCKTMv1sz2o3E1Ago=;
 b=apqI23X2SVZ9+M8A+ttaSq5YBDVyFQKLVyzVwDjzRtKOC1kHelynpGf9RP1QdE/TvwP/zR+/Z
 YvgROCRzc1bBZo+i4RJIFcrUR5DfibuWA8zkzVDZ3yvGhd1AJneFOdL
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a1ad4 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=r8AsWDEhhASc3DpKGSEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/LAcYZn9srRv
 o/xMnyi3MIlhRD+mvAWeJjZjYZoA4+7y9rFDYT+2Nu0Pocs3xEleLkpu7GGhGtNR7lvECDhTvCH
 3pS081E+fMkeeloKjrXs4JYOTGqZQVU=
X-Proofpoint-GUID: fl0XwcBavnyHMbJfS2iP8JnC8Uiigfyn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX8zFT5AO9HhN1
 5VfYSH4tPJGjvaenBnfDaNhCXurdPKKAguVOAPe/yunSlMKqmqj3bmT/grOZp51cG5raJJPbjAT
 I+Sj8q5/y3GgVDKNLI2MPYq5o0ZrMNNpbm4ClQzsXXfuO0mn56lUFI5rg5j51360HwSIa7X1Xet
 MpI5Q7aLNDdMUHr6mVJWgzKiH/NpkOoyxBDAtvjg0ISeb/tWH6EoUhLt4Bl+HsJW6lXtur41mYt
 zD7kWXDWk7UIs5idAtPuGyQRRJnIinJK0y4RicWNFGqcaWkLyFZk2rITPmzTUUZRjkYJWM7vO3i
 iY1YxhiDn/3CVDi7rcWC69qAcJLwKLdH4Fe/zZGK/LA6air3iHRkpDlpyGwLhoaMkgRN9/KqORH
 wzAiLajIPSHPqVbsjabpbXQmI2CFOIIgs+G5UGe4TzvdZkWxGHBJhcrfZgweT+V9bNWIJsiANn4
 B3FzgKQQ+wmuXwDvU4Q==
X-Proofpoint-ORIG-GUID: fl0XwcBavnyHMbJfS2iP8JnC8Uiigfyn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
	NEURAL_HAM(-0.00)[-0.957];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.214.198:received];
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
X-Rspamd-Queue-Id: 5062C5032C
X-Spamd-Bar: ----
Message-ID-Hash: ZLGIGNMRF4Z3NGXB6NGOVVUCKUJAMO76
X-Message-ID-Hash: ZLGIGNMRF4Z3NGXB6NGOVVUCKUJAMO76
X-MailFrom: harshal.dev@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org, Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/ZLGIGNMRF4Z3NGXB6NGOVVUCKUJAMO76/>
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

Add tee_find_device() to check for the presence of a particular TEE device
registered with the TEE subsystem.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/tee/tee_core.c  | 18 ++++++++++++++++++
 include/linux/tee_drv.h | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index 1aac50c7c1de..e28eb22b4d49 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1354,6 +1354,24 @@ tee_client_open_context(struct tee_context *start,
 }
 EXPORT_SYMBOL_GPL(tee_client_open_context);
 
+struct tee_device *tee_find_device(int (*match)(struct tee_ioctl_version_data *,
+						const void *))
+{
+	struct tee_ioctl_version_data v;
+	struct match_dev_data match_data = { &v, NULL, match };
+	struct device *dev;
+
+	if (!match)
+		return NULL;
+
+	dev = class_find_device(&tee_class, NULL, &match_data, match_dev);
+	if (!dev)
+		return NULL;
+
+	return container_of(dev, struct tee_device, dev);
+}
+EXPORT_SYMBOL_GPL(tee_find_device);
+
 void tee_client_close_context(struct tee_context *ctx)
 {
 	teedev_close_context(ctx);
diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
index f3c5e106d853..f592c07b7894 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -215,6 +215,23 @@ tee_client_open_context(struct tee_context *start,
 				     const void *),
 			const void *data, struct tee_ioctl_version_data *vers);
 
+/**
+ * tee_find_device() - Find a TEE device matching a predicate
+ * @match: function to check TEE device version/capabilities
+ *
+ * This function searches the TEE class and returns the first TEE device for
+ * which @match() returns true.
+ *
+ * On success, the returned device has an active reference from
+ * class_find_device(). The caller must drop that reference with
+ * put_device(&teedev->dev) when the device is no longer needed.
+ *
+ * Returns a pointer to a matching struct tee_device, or %NULL if none is
+ * found.
+ */
+struct tee_device *
+tee_find_device(int (*match)(struct tee_ioctl_version_data *, const void *));
+
 /**
  * tee_client_close_context() - Close a TEE context
  * @ctx:	TEE context to close

-- 
2.34.1

