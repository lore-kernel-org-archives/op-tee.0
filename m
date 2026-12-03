Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763FD606A32F
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 08:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IO+4xBr2
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C619845523
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 08:54:51 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cxUojN5M;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IO+4xBr2;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id C1A4144F32
	for <op-tee@lists.trustedfirmware.org>; Thu,  3 Dec 2026 08:54:47 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jnmD3478778
	for <op-tee@lists.trustedfirmware.org>; Thu, 3 Dec 2026 08:54:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=; b=cx
	UojN5MBBtFmEc8ObK4cMLBlbNVGp+2BrtioANzAi6ZK6fDp80grv/r8UcbqcdaFf
	MtV5JcBbh8+o5r7N1OccvNBGSunda2NiBawbJlaV9wtrjx13tfQIq6hyokXPXhi3
	OrKdgRycBm0DQ6BZTKWVydEIRwgT0Z+JaBR5Iz888C5/GJ6ucNVkS2MSB/vuOqI7
	GJz8Qo4ot4aztw2r1z91q1+8EJxuOHt+dq3VsOOOFSaBicBLy1oPCh8IEGZ4pRE9
	p9xL5rIaK+5auOWfR0OhU5aj8dLjxCpZGdyWiX86PltRRF39t53QQhTLYcLIbuHX
	nBHPGP7HIWrT1DtFvFwg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395gjrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 08:54:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso1578284385a.2
        for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 00:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288086; x=1796892886; darn=lists.trustedfirmware.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
        b=IO+4xBr2e9Psext2Nq3xBM3bvtcjiEb1Ds62E2ZC82v/luJ4nKDna0vtyRhbAG7trs
         MR0Gx457F/ZjgPyS8VT51RQfhS2iXxmr9+ujbmsTZ7Q6h/e+gmMYjVplwwbVbP17jM/4
         1bqMoQ3JoehQcR+C4Rb2yGU4TRvdXeOhUNnI4XxR+jbFkZsXXp6TEM/oshywejU3e8z0
         6pTIAzSmYq8I72/AN5djJYMLSkwzWZRf0yGQ46yMjqsz9MvTQLH10HrzMc9bKwjGbY0+
         CyppQ/OUiC7MPF4aCYkvhp9QqWA1s+j36TZXZNfPEa4z+KzsnpdMruYN02YTnUITESQW
         HPZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288086; x=1796892886;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O20TwhjU+5Zj1vld7WlF0LwILITz0CGRBXzajDjdy4M=;
        b=Tw3+NODHKWfc2zUMKoeaBMmwG1VgP9s/4v88x8pu4YaupI3rSFHvqjC1CNVgI2Bb9b
         aOygLfJz9rwlBwxXdX+/VzRS+2HtAclA2mSlSb9qktxyBF3yXfm1ugLwSF1QFpn7tByi
         oSde14mPAUACRTPhVtvwq/3e/X5z7ZlIT50WtoOrcoSP9WHECIwPOwQKF7mU655ggaQs
         nwfjPW1Ycwoy7j4jcjt2OLbcpP89vlf8k9SqCid9jpA9miyAxDK4A9eTj1Pd6L+bQZNo
         avCMRQaJXRdBvUlOWDiNRg9PikV5gpaopfSXBgHIN0o0aG0Ug7VBe1RjHO5e2KuMMGY5
         YMQg==
X-Forwarded-Encrypted: i=1; AL+hErGSqn+nfYFI+PsKsmOWcrxMMImgeqeEcNfTBENbHg2Bnec0/b8+V0N/GIfJuQdm7NF6LAnz8NY=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9+FmYBTsI0rXWt6iGtKWvRzpSu+C2KaFrPJKTHrZ3jtUrUwQoX
	iJtX+Kr9dHJcGii5Rf5wbDRclPiidZRHpuPbtzS9tF02hFhL3wc3SY2ovVdDJtVNhsHAwwCG8ft
	V2gaeL3ObU5CniR4bDKoKLEQnoq7sjLGiA1Himi3QgvUj5sdVU1e7KIRHRaxcYpzoMFGYC3FX
X-Gm-Gg: AZFdTZdKkmzuf5SkGStKQWFfIRTu9K1fy1ieiuYw0HvUqrJ1A1L86M7y4z9mTmEaIVj
	DDIH9icRGbxtz0RTh/jl9LFrjwJPKI6DtJieOMbn4MG8Ls1hOz03bNMWAXRlXzaWoK/8aNaUB9R
	afHXUq0ZVStCPpIzZaWfXpQzIyTrEcFtTZOVFtK++cSQB/rCQNrmOtOCRT5lAypLwaH3IFmaInw
	nItBj/Ewb5N7ll2pI+1LxQeUOjcZkfR9ptZb787dnDBwbzmMlfPWLb2GinI113pzBPQj9/WvYMi
	SOz7FSFxhrBv+OTYKY+8XT8pLGCJENsb6sBX8mRGs6etHL6SN+t4Otp3+6U45Pni2v9jRzwrlcv
	SdIjgStSd0aoI8kGxH1uhno/c9pcgIipzn/EfcXb4UUVklx2lurV18twGI/dLkdG1qSbbQdE4YS
	ez/MGTWUxo/Ss2hFcReX3nYPrxyEu4ZlAA9614c+n4ggFDQKLAIPkarc4LvO2kTNW+alKXcwDgk
	dY=
X-Received: by 2002:a05:620a:450e:b0:949:a13a:34eb with SMTP id af79cd13be357-949ba966a19mr8289135785a.29.1796288085638;
        Thu, 03 Dec 2026 00:54:45 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:949:a13a:34eb with SMTP id af79cd13be357-949ba966a19mr8286830685a.29.1796287664915;
        Thu, 03 Dec 2026 00:47:44 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm17858070a12.22.2026.12.03.00.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:44 -0800 (PST)
Date: Thu, 3 Dec 2026 09:47:41 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Subject: [GIT PULL] OP-TEE fix for v7.4
Message-ID: <20261203084741.GA136796@rayden>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b112e56 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXyLg6Su8nXSJm
 aeauHAfjbHERea9oAhVzjXjcDVNyTkJFfE2muwFx/2K+cKhIDauopGm8QXIh+FUQfxRKaEjn/wJ
 L9QAaUnRSGAXm6GuZ9zxpH+Es4vX+lv1B6Ql+onFe5dtnyn7f9haeOX8u/YSQsEcIP6SSCS9kZE
 HHDcRQ2tAlNaHVwJPG4fULyItWXiTSox4WEE88GqFwnLgKVoaUROvi80rjMpN+C0PstEq8jH9wZ
 den1rgYQEWqzLowJlEBlRGdbOm+GkkZ7rCfk1ogcJWtvuFhrlsKSIrHc9/joAl5AV+38Sml+9Em
 yhVdXsQFpxPM3NpyFPDxu3hdV5525Ci4yqHB3SogpTEAfjgUFzQ2H/rW5Yn2sg/ustJthi6On+v
 Kl2DTNWk7EcIkb9XVp8QeXMusApHJGmqrljW0su0kuu+GEFDt/zlzMvksQC5ww9he5+bzBcnGr5
 lYaRacu9ice9Fr0Yleg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX6NDhjFSwAUeS
 TOpB8cnw0xxdDRkL/mAHGX8uwruHvcDezJ40p/qYYDCmksHoKqY7I7dxWEIKqmSzw6MGzmfwifl
 Zcq7yOzO/8CkO4wLKOKCmdv3k9EZXEQ=
X-Proofpoint-ORIG-GUID: 3bd0V0EhEpqauJZJgJXaVL8cbIq8asjS
X-Proofpoint-GUID: 3bd0V0EhEpqauJZJgJXaVL8cbIq8asjS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030035
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.222.198:received];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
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
X-Rspamd-Queue-Id: C1A4144F32
X-Spamd-Bar: -----
Message-ID-Hash: BD5PSEHLL4WAUHR4KYJ2XGADCITLSXO4
X-Message-ID-Hash: BD5PSEHLL4WAUHR4KYJ2XGADCITLSXO4
X-MailFrom: jens.wiklander@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/BD5PSEHLL4WAUHR4KYJ2XGADCITLSXO4/>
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

Please pull this small fix for the OP-TEE driver.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/optee-fix-for-v7.4

for you to fetch changes up to a06ba9d002b09160f99b19996ea244726765811a:

  tee: optee: allocate a bitmap for all valid notification keys (2026-11-03 18:25:19 +0100)

----------------------------------------------------------------
OP-TEE: allocate a bitmap for all valid notification keys

----------------------------------------------------------------
Amirreza Zarrabi (1):
      tee: optee: allocate a bitmap for all valid notification keys

 drivers/tee/optee/notif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
