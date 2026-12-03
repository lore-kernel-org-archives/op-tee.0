Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F158606A322
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 09:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWdGycks
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 532FD44F32
	for <op-tee@archiver.kernel.org>; Thu,  3 Dec 2026 09:07:04 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MWdGycks;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id D5B0444F32
	for <op-tee@lists.trustedfirmware.org>; Thu,  3 Dec 2026 09:06:58 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36ke341388744
	for <op-tee@lists.trustedfirmware.org>; Thu, 3 Dec 2026 09:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=; b=gQ
	2jnfuj6Sq2O0YhCamLEz/EbtiSTZKP21E7soVHIwASfC91TSffFh6oddgFK5tuLM
	t1INAUc+AGW0yuu4T+rKqlfZeWyeLkE8COMDTIlJW6N3UKfsc0G3OmF29TaXeMqR
	D6Qn2UTfucKVtJSHYhSb6+l5q5Spx9cftm/nuQylyxTEW21GJkkOwdsJj+dVOCm2
	Ibz1RP8ZPdAkZsmb03ptbgtAgAYHpUcXaKV1Hr6YyNvHdonfpN6hciOM8259BxIv
	S5UIcxGxeWImwEXIXxJlZmQVVRSivLO+6wbO1Zp9i5tuG+jWi+q+PLyVr646Brgw
	Zc6ToV3zdLqN9VxJkLcQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28hye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 09:06:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so2412442185a.1
        for <op-tee@lists.trustedfirmware.org>; Thu, 03 Dec 2026 01:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288817; x=1796893617; darn=lists.trustedfirmware.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
        b=MWdGyckspbBMxWzZvAFTqz+y/9CbhSYX9dU3djoqZrgX1QDl9eIdHpmuqT9Ard+wyP
         JTFl4DGwMrDYDranvtnYJV4iR4d8trDmcv2bgYx3dqM30k+gm3icbc5iXbbN+5OT86da
         I8MsL2Apcs5IF1KtysZmqoWxAYVrHkLZcJ1I/3XPrx2x0mBXrYfoPOG8xOBAexdQfiZx
         wC5RO95TPdQQViZ9I8vbW8oNCcwNGabLagdqiMbXGpZBI25l/7eT+iGPA5cKNs6CPrc/
         bJhKkHg0kYf8kJQ0//mEHeGt64cmWFfXzp8nMLEvEVZnD5kM2Zn2BprtCLP6NyMnDKFZ
         NYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288817; x=1796893617;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
        b=tu6uAh31F2EgqCoK48Zzurkc/4Lb4chR7IpqJpDovy3Ng/jkuLksbYPVoBNND6WUVl
         wnRmOoDSvNy58A27ALkabmNUmft4eL4EQvgUtNAX38ldoufHWezhh+wsjG429flCNbm6
         q72I2Tt/y18YR5MSyb/rshSfX74jJjGCDFYoHPxzBKRX1n1moRFk48vHT1B2hWvp16SH
         vEXsK8h6AVJRP7NCVeUBKbvdZ1I0WfckdUjwHahO9KmgnLtaSMonEcTahU8kVmcWjV3n
         6fciHJn2w5Wa+Q5R7LB8wdNCYG02jVLkntXevATKjiQEZxCfyxChsDbxHxwZnULsR16A
         SWdw==
X-Forwarded-Encrypted: i=1; AL+hErHjbaONxm0K/3Usx3AfnbjmWufErms4v/us/fX4x9kYpEn1bSYBNnVLFYZTjuV7lKHRaC4VbqE=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z8NUio6x2FpqMMSPgmPeCrEYzcrFrbWXIXpeDYg+yGyZTW+TplT
	R5OtmTSUBpCdF5ear7IW/3UcXiUr8dGZVAPlnwSkXJOSFoCWBBGgP5qIQbvSyPJvZcUWobps1UE
	/VJ0Y7xEZZrvMORUlvHOjji/lmohwFDTz++bqBiEec/WjssU2lm6jvhMAyJiFMB6YNzf96fH2
X-Gm-Gg: AZFdTZfrTmOn+IWK/I3adSU0FmhtCNDX+B6YuQHlX8Kb6xdsfjvux2Qs5bvCGL4N7IV
	Y0xfbMdsiu1ArdMc4AQY3SX+SMnZlpMKxX2nU3IOPIVo9S1QFHTuYUlcIVL+2np/VCOsEqlEN79
	RpF/2LPFcnEF6r/NYoDSljJLdXYzkbHIVt6z/0G10TFh0PKgqnQBPbfPS+Jbxcj8Oc8K/mR9ua3
	6B7s6W2ksgapuxG32YLhMPLtSuxQViuwer2L7/hxuROaxY9eAKyEjhS9rHPfrBJU4I5bzy3uKKw
	pMgB2VNDqdCR389qGlUAhIxbmazeIx9H8DfLi892+m/Y4QcgRK37fSTUjjIsUnaVO/ij3Szbh2g
	GrtuaB1xKoy6mF7K5pvW0B3WI1CKD9WAFvChVBHj9Sm9v3Pwt72BE3sKt8lsD8BtJVo0SrDKn5D
	o/RmeQVp6OSgC5zCJTr829iyFg7rba5VythvmEgEseiI035cMEcMW5pE3X2/o3V2R5sjFVRpshn
	bI=
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr7848727885a.61.1796288816584;
        Thu, 03 Dec 2026 01:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr7848725285a.61.1796288816079;
        Thu, 03 Dec 2026 01:06:56 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae688f8sm1469279566b.25.2026.12.03.01.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:06:55 -0800 (PST)
Date: Thu, 3 Dec 2026 10:06:53 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Subject: [GIT PULL] OP-TEE update for v7.5
Message-ID: <20261203090653.GA138817@rayden>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfXxmzNnt7BP6Bs
 gMJT76p8t39oYpHRXErOSLQsYMHJwva4dvmzmwUxrr2hCN0G0FP486j30Tz3JwSyr5bKXZQwWKa
 JEUqKpnV+CpYa9xaxML05N2MHP1GEx3THbrDYWzvXJL4SxAy5IfsM9KXz0MZtxOu/yF2f70zN0M
 dEM5ed85m57m2fIOMGkvc11WF2cMD9QwJNCqCvzuH6mbTNlMhoBcLF+90YUhI+IbKXzNlVCId3U
 g9xItIT2blHHaoTHxOBvChIr3VCySo7okoYoARMI/ARoF3aY+D6wMQU07rUFQpHYedbe+c0xQ9V
 hp0brPKXO6bVKbdv/O/wOSPwUODcW3MyAxm3LBYSIe/qKPqiKpggz20tpPVZ+EwuZvXvofDVnO/
 CV8DCf78NvAfICRlK5SXRCIy89Vlm+Z0uPoUHVXOBDgUSI0iX7KF9pWIZ0yuiydmyRfnGKnwqmq
 RxOZ6rItgpjuK9iPkAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfXx3vBwaaKggs+
 Ren5pXoDEih75cL7glgZM6EXL3I6RNOD67QfABSCKQrpY5bB8AuJaS3hNbjc1/TDcmPqUslquL4
 eNyf1THShODQy3QyDgFa96W6EhdjCWA=
X-Proofpoint-ORIG-GUID: ha-s01M5GGA8Ff4isb5itf7bBkUWy1Xh
X-Proofpoint-GUID: ha-s01M5GGA8Ff4isb5itf7bBkUWy1Xh
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b113131 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=Cb2_Q8YfTQsDjjc_npEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030036
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.60 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	MID_RHS_NOT_FQDN(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	NEURAL_HAM(-0.00)[-1.000];
	DNSWL_BLOCKED(0.00)[79.136.84.34:received];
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
X-Rspamd-Queue-Id: D5B0444F32
X-Spamd-Bar: -----
Message-ID-Hash: EUXSDJQ4S4NGHVYJ5EVR3SHO2SUJYRCF
X-Message-ID-Hash: EUXSDJQ4S4NGHVYJ5EVR3SHO2SUJYRCF
X-MailFrom: jens.wiklander@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/EUXSDJQ4S4NGHVYJ5EVR3SHO2SUJYRCF/>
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

Please pull this patch to only build the SMC and FF-A code where supported.
The OP-TEE driver is still only built for Arm, but that will change in a
not too distant future. This is a respinn of [1] as requested.

[1] https://lore.kernel.org/op-tee/20261002145140.GA784348@rayden/

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/optee-for-v7.5

for you to fetch changes up to a8f87bc58da17eef9467c4231dcb216e932fe055:

  tee: optee: build the Arm-specific code only on Arm (2026-11-05 13:38:45 +0100)

----------------------------------------------------------------
Build the OP-TEE driver's SMC and FF-A code only where supported

----------------------------------------------------------------
Marouene Boubakri (1):
      tee: optee: build the Arm-specific code only on Arm

 drivers/tee/optee/Kconfig         |  1 +
 drivers/tee/optee/Makefile        |  4 ++--
 drivers/tee/optee/ffa_abi.c       |  8 ++------
 drivers/tee/optee/notif.c         |  1 -
 drivers/tee/optee/optee_private.h | 39 ++++++++++++++++++++++++++++++++++++++-
 5 files changed, 43 insertions(+), 10 deletions(-)
