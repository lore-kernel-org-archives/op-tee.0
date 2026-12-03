Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E7606A322
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 07:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0d1lmCQ
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 5ACE14553B
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 07:57:31 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0d1lmCQ;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 3DEFE44F32
	for <op-tee@lists.trustedfirmware.org>; Thu,  3 Dec 2026 07:57:27 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k80g3897306
	for <op-tee@lists.trustedfirmware.org>; Thu, 3 Dec 2026 07:57:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=; b=R2
	DdiNUx0hz02tb0ZKfxvz93rWtj4s133956gqNO4d68yvgJknmg8PRRjz9b7R80yV
	6hpAXM6ijS+Y5SwbQZwnB9XcDXOGRfL5xilzQGUDZuJ/MJ5jaaxzvanVq8T2cnCg
	Yec6V+oIunr4syy4N4vOpYa5vg+z4pYXZIF/9oOKeXO5e5saSGMK70Broevb1Oky
	lck7Ildiq3Rcmbo816yuxEJ31eAsovPuNxZXVTe+8992Ld7cGz8jBOUZ4GqbP+NS
	mrTHbz1OLhhqSJsfoFIMU17bX8vNfdiZvtHiLS9j0khRJqhhQlSTqJcv6M3NxlcY
	5EVyBXsfM72CuioJltHg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr73qfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 07:57:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fcso743298485a.2
        for <op-tee@lists.trustedfirmware.org>; Wed, 02 Dec 2026 23:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796284646; x=1796889446; darn=lists.trustedfirmware.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
        b=d0d1lmCQgDKqef7mwSdaNoCDBdAoAnsAW2fbZLAsrYjDV54WYJR1ncZcYy2e6gRlSZ
         +XfQZQSMPG5HWIOUDKBxUCzbTRhUKioyZOC18/s0+oHwRqVVKbmRziUbF7O5eGjseEnw
         x2pzFoIBJhWL2lKk/QM25R1Ai2LRGsV04o3V5r18UZXFGp0NOH6WoeS2XCDXEfyLgBwH
         2vlWLCu7cEiGeosisrcFPScvkSuHPTtrfAumHxK7Crtkfgs5kQHT4CjInIA16No/+1Zs
         dn2H+rJ2/VDaFYB5cCB4KlQ2DSZq4oPSYm2m4AW54lwfsfsrbiUclGcEJCD8EAzod4WO
         NU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284646; x=1796889446;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
        b=mADajS8bZVolSfF0wiUA3wJIGtMLn6qSkl5EQQnhu0UrEMUOCCYIT3FI0pDLph6lgv
         zLFCJId/czDix0kjXdF7PdooptHTZcTmmE8nAfpR9P8lKtcUK59YYEdBKQu+lPVCnOY2
         goPE1GDGLGUYQe8025buAS4+rckwat/M6Wo20nVmilNjpkEppBF4vcyit5EVBF+uAPQq
         6nvScyreHAdUfzf8qrQge7yqQqosSGTrq8uFhssMszpwIDW5gdy1G21SQSCwhpU74l/0
         /+vJpbkd8w8gZEBRUKOj4+jI78OolAoINkMZ2dLbCYrcQjen+5N8/wk9sJTVXWsI+FJ2
         aWaQ==
X-Forwarded-Encrypted: i=1; AL+hErFU4PJfytijigt3T7C7sIhrapqliFMSRzqbemU0eFBMww4WnNiEWwVvaBpRJfj0mVvPY4HUvN4=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9wHwUAxBjArZS2C1WNEIWSWXUFTa+eLTJCcFOGSwV7Kjb1DKCR
	t2KuxWGa4Cud7S86LwENZGSTOJ+NVMPoOo7DaBV4pjmRz/iTuOdFAGlRAmnO2LpevE4QnlVw7FC
	KhvsqM5p3xouU22m+51a2Nb5bKdvD2T2h3NHSqjleDWBY0iQT3tRmRtjHkrM0adOdhDmeg7Dp
X-Gm-Gg: AZFdTZftKX+RcupWKskMYkXektIT2OHi+cVIOqYGkAPFJaM0vKLNXZ82Gi/c8nGgvP0
	ZwfGiOQlp9Ku0fue7TgZVpQCOOud10eQL/aRmpzx5+EJZ3CQB+yLk7JqFH5Cb/pKOGw7SlQuyZc
	W5vLN4Re28+Jvg9wocTS82Y/lUGw8P5qTeduu/CmcByHW6MUvr3QDDF2u89wHZXMaRXuMfpC0Zt
	obptrKBb2/By7/xM6C9cJ5q362IqpiYoeUFMcBs5rY4ZOpSoS1KIst4XkvWcev3W5JBqfNdGqgg
	nRt6O9XR+LWXmm3USrFdWCICnVWLTCnCXe8fWWhQR8lar/ZR78r0x6dIeb5pacU9QqF8sor+sY1
	ZMN0wp1HFwfVgjRacPQBkq8gHL/AL5Sebi4E3BgHJMNAlGfNLjdswp1Xr5oOJi9E3bSiCLeuKhh
	rRITTM9ET9hBizRIzh77zA7/Avz48ahYddNPb1xvVKDizEUcc1GuPZWe1LuMsRO2qCEtbG6lB6W
	Gs=
X-Received: by 2002:a05:620a:2605:b0:949:70ec:7e7b with SMTP id af79cd13be357-949ba9a030cmr7669760985a.34.1796284646014;
        Wed, 02 Dec 2026 23:57:26 -0800 (PST)
X-Received: by 2002:a05:620a:2605:b0:949:70ec:7e7b with SMTP id af79cd13be357-949ba9a030cmr7669758785a.34.1796284645547;
        Wed, 02 Dec 2026 23:57:25 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1420081766b.45.2026.12.02.23.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:57:24 -0800 (PST)
Date: Thu, 3 Dec 2026 08:57:22 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Subject: [GIT PULL] TEE fix3 for v7.4
Message-ID: <20261203075722.GA132907@rayden>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX9nmwHDlGD2ZB
 zMuDvt5yYYxBODuR9tspqTDaRue+wfEpuAkojQcHQy5S1se5mwm3m/AaRRHFu14HUvjsR/ihFNb
 yomqT0oYZbvMfdmXc5WwZ1m3aeXT0ZA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX9oJ+Cx4VaBT4
 +Xpfv45AOUSgvmD7u/t74vjT6NQ+9yIvCMyyvQvBrfp8CR7NGM2y4zmf1BFOn6BcQx5QpK5SB7K
 DPb/k0SRKtp7CqSiIjiVsc/DGpAfTIYWBpW3wlNPaK6lIMQs4f4InV/5cLct4oCnRC7bDqNbymU
 MUGN3bqWV6zkpVNV/0dxk54EI69uk5w9+Bpi/l8itnL6DndOTIq/EVe/BkQkus1IuR9rHei/M7X
 HLr8yc74GQJtU+Jmaz8kTrJNYCAy2Cc1lU014dW6koPrEAsJO3ntNs5gPAzBqEJ9J56XXkTHsVh
 2KStoIGnaO1RBjy01Pa/8ky8S3GzdDyUzVbmHG9TQq4eEB4JpTsWURpwEVsfYtd5SMH0PuV4QuZ
 GZ9CpD5AIf70IraBpJ2Gou5kyshpBtZbDWLclLkDtv/oXvnY0qBeR/WcaZ6clx8pweWtWM/cv6P
 P68Pji0untSTtVZb2ZA==
X-Proofpoint-ORIG-GUID: ZDN7ZX9IRMdcCXPnrE_ZC5duQ_sW-Qv3
X-Proofpoint-GUID: ZDN7ZX9IRMdcCXPnrE_ZC5duQ_sW-Qv3
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1120e6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030031
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DNSWL_BLOCKED(0.00)[209.85.222.200:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 3DEFE44F32
X-Spamd-Bar: -----
Message-ID-Hash: M6SP3FFOIP5MCOYZR73CJ2OZJ2XW65G6
X-Message-ID-Hash: M6SP3FFOIP5MCOYZR73CJ2OZJ2XW65G6
X-MailFrom: jens.wiklander@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/M6SP3FFOIP5MCOYZR73CJ2OZJ2XW65G6/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello soc maintainers,

Please pull this other small fix for the TEE subsystem.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix3-for-v7.4

for you to fetch changes up to 12f2ff98369b3b1072e8ceb98f3bdc13154304bd:

  tee: fix page count in register_shm_helper() error path (2026-11-05 13:44:45 +0100)

----------------------------------------------------------------
TEE: fix page count in register_shm_helper() error path

----------------------------------------------------------------
Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

 drivers/tee/tee_shm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
