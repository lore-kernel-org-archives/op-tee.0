Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0FF606A31A
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Co15N02i
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id ED82D50350
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:21:34 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Co15N02i;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 077175034E
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:21:03 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLEfZ4U1715404
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=; b=lsueJlFsLaAIJ9oH
	bBFHK+Zzn76zXGEb6yphIe8vlsiuyYqiZws3LGDdnMxHWxbESFOhaoe8DhhlHRmj
	8Q/yb84bDj33rXmpXvG6bMBPvRy6/XF/BlEt8iwK2j2iFPtqGj7JQc2d/Re0RbGo
	hqHG3rwTN5NgH89j92SY7COAldiSXM/h9ElRPisYgJxO4KP2a4K5/8b488trYA9N
	N2YvD0sqnzA0GWPscZuWJgBCBckk9Y+6RtHAUmGr9dwHyT4uZdB0G0HRjo5PWZdN
	IjPRzDNm5XVyjKEmTMNJih32ulW2R2nY03pgSWrBEkTw3YbUSqEPSBx2Y4xrpIwK
	wDVkmA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pg4fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:21:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71af31576so12798705ad.3
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 07:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866462; x=1798471262; darn=lists.trustedfirmware.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=Co15N02itdyh+spfj5NCkwJDsmVPeQ39PDtjUpSnKIcqiObVK4r41tyrOyQC9zPc9h
         9uLsdu/qyw/jHt7dfGfSvyLgDRIqKW91W2SFutwMwDZvxoKT/hsPGnulNt6fzRLTYZnP
         Is7EsZ/Zzx06pW4SJGwKytUwVMKUW3VJsrLJz+kQ+D3r+7cYvnmBD6jKW9+i7qnphKKX
         yi8O4pYkRPjXfxAkDLx+j/XGmGqpDsp0z41fwh+qr1VAzU+cZdYGR2bVk4XrwD4ZOtZR
         jXEo13dRBpCZFIVo99RWK+ohzeIJxaBzq90LH0eMcv/Mi5zKi8JqKAWOw5seGSTSO1iE
         xrDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866462; x=1798471262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=R21I/YAfWSakmm9zVr9z+/aLudid//5FUsdyPqDG4CobaWrs2IA1pgEuViLAubNznO
         fiyONWrF8mOt9kEILg2nhKLLSFZHcz0ASbVdZRsZucg9Yb6ecynyL1LcQeOwRdRevSeb
         y7CZDE7bq5LgTES2+JYsFx50vdD2rQM38Gy/wBpsAjSrHRgOdRKmfEOqFsYHHmYunAj2
         lKGOLmGYMnaHWBUgHzuocXVga67lBH16/zzOKd/TGibSfthE085HqlkrlaEJ30//X/pO
         8FGtwCM9SvLChpTQj9vZmjIzHqwt/ZfhEwoXyBnGBdHPXPxlWdxY5ESwzNtbgUUS6bUu
         fIJg==
X-Forwarded-Encrypted: i=1; AL+hErEsgnuqmboWSpgFeIcMnMHUww0sYsyZLFRlSfW9/SW+3rK7Y9W5OaPEmCR1Ec7DE4GGnlSiuwI=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uFA6QjvhKYRsQwASGXdH6n94KsvvTZA5C4SgzXvuaOg5n4pKr6S
	FzUB5IlOWIlXpqkYLFILdnuHNn36jf+Fb1vE9RolUYXkEZdffsQ+kKe1aIJ9NhqHgdLf0YMIFJ+
	zoKveb0ioplyjdcdzmRmvVBa3KQj0vh4+jce2enG2Jg0wWNXJIPrp7RHN4lckPyZOGWq1ysxt
X-Gm-Gg: AZFdTZdlAxbYkCHCXlxPtIgp1a2susQGozBz2yMQl04WwT4EGy+rFoU5K117h4YIowt
	FfFlz7Abr3tLexp2duVnP8HGR3tNeSDcxHMt7cmQ5vhtD3lqUk1K9ZMxPC+Im+VbCkG9GtD6WBz
	JzsmJtK2GG7sXxdJ5jQugFUk+XXIyT2V6FBT8WCfLycKHtQKUKSfrCTM7f8W+LptIVHL5Beh1mg
	n8o4rDR99VCBulawFYypNxUA1Mja+5fw2IiN6fDPID2YvwBjifbAalXjqFcQtUc0zlEIXB0slWl
	jvQEWxqjF7ONO1HjkbHCz4OsD9kLsnaijlKot96tFGeNdsLGg4IMOrvwaJ8SylzELj6KEBOjELU
	05+XqqigRDfgRMoiV39xyNbgbCNi/x7LLbLTubHJL9Dxt8i/dGk5o1FxSAnkrqLC3oG5SPYwOt2
	i6VPSUSirdoiit1cXj
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545575ad.60.1797866461685;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545345ad.60.1797866461187;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:00 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:35 +0530
Subject: [PATCH v6 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-tpm_qcom_driver-v6-1-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2943de cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JgD-YUzshqXqmXQyjHwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfXyKAqt1ZuTFZa
 wGBh8AdA0TR2rLhMAZJee2V7EF65fGUC4XzhaOJ2YNjn77UZJe80WoxhyuZwShF5r2M3Fy1pB7V
 5kRcCg8moLHn9uYPmWUZChhKDTu/5G8=
X-Proofpoint-GUID: LJ21wVZkryEEp4Vb6wg1QddNbHbzZdZJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX5WQFpYGlZTkq
 mn5qQ2VP/C/KKJJRWubNCz59xCOu64MPJz/2mD6uEdQG4hq8pkz7Kv8O7RcpzcL79QHpWlbM5mS
 OJf1W/50jASkazoHy7Bs/a4GzenTq0cmaywV+joxOefU+VzfULlLwrXb3iVi2ykUVcMA2iowRZB
 V45C6jT2vZiKynNfJUggJuVfYujjwSEOPmSNDcPjZj1xBL8G0K0SPsir6VAmQ8YLlOVsZI0bCIq
 ElHkj/g6cN6qoW30NxpCKnHmbgdNdM5pMaKh8EY5aZJUk5a8hLBpwbsrvblPsorNaPFql6FxqRR
 XTF4KEJXC4RoShRr9OjguM9r3XAmUG4Gp8/Dno1Qne4DKVLej+J1yYRbSEWsl2GEpMfxCCiHddM
 nBlK7eHijOHBKD+I4RxQXYt2svKc/Sa9SbRFWlgW+QLhwshLQTqEyDBRIRyLYT8scDMEpv4Nuyn
 f1xbRLVhq+U5DcSRi3g==
X-Proofpoint-ORIG-GUID: LJ21wVZkryEEp4Vb6wg1QddNbHbzZdZJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210037
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[12];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca];
	NEURAL_HAM(-0.00)[-0.935];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.214.200:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 077175034E
X-Spamd-Bar: ------
Message-ID-Hash: BM3AQPOBGWXSMDFBCYIXFUMK4BG2TRWA
X-Message-ID-Hash: BM3AQPOBGWXSMDFBCYIXFUMK4BG2TRWA
X-MailFrom: kuldeep.singh@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/BM3AQPOBGWXSMDFBCYIXFUMK4BG2TRWA/>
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

Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
is enumerated as a TEE-bus device, allowing a client driver to bind to
it via its generated UUID.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/tee/qcomtee/call.c        | 4 +++-
 drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index 96badaf98795..0c9fec95c9aa 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
 
 static const struct qtee_service qtee_services[] = {
 	{ "qcom.tz.uefisecapp",
-	   QCOMTEE_UEFI_SEC_UID }
+	   QCOMTEE_UEFI_SEC_UID },
+	{ "qcom.tz.tpm",
+	   QCOMTEE_TPM_UID }
 };
 
 static void qtee_release_service(struct device *dev)
diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
index 9278a361dc70..9fff9dc5fffb 100644
--- a/drivers/tee/qcomtee/qcomtee_msg.h
+++ b/drivers/tee/qcomtee/qcomtee_msg.h
@@ -106,6 +106,8 @@ union qcomtee_msg_arg {
 #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
 
 #define QCOMTEE_UEFI_SEC_UID            413
+#define QCOMTEE_TPM_UID			81
+
 /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
 
 /* The message contains a callback request. */

-- 
2.34.1

