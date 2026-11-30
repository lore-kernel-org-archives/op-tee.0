Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F0C606A31C
	for <op-tee@archiver.kernel.org>; Mon, 30 Nov 2026 07:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZyAUeSx+
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 16324454E0
	for <op-tee@archiver.kernel.org>; Mon, 30 Nov 2026 07:02:27 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOAj51Xf;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZyAUeSx+;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 0F8E245274
	for <op-tee@lists.trustedfirmware.org>; Mon, 30 Nov 2026 07:02:22 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HJvW3367575
	for <op-tee@lists.trustedfirmware.org>; Mon, 30 Nov 2026 07:02:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=; b=SOAj51Xf8L2529I0
	asKOdLy9LwjGnjburR00R8e6cdxC7RWfj9pqzfpjEr7D0hJ1IZOQEimvlpwIVbxi
	+rnKg/d14hSBOK7VkzlZcLqSwQ7MzteZyQ2vuSpbq5qWAV+zJynTT+j0TrQuNCov
	OcM+n8vcgsIE2NWYLZOQmxO6eagKdeTVd9rSoU3D+gC0kBmjvQJKfrwCeU4SYjiE
	a6PIvlZzLIBwgIztvr6i+p+PWAqMcpOmsdjjUsGtiJPof0AA7IL8XsGQuUYXhDLq
	mgx71P+AlWwYeB++OwBry1BhJOdWAcKyTE/uxkExa3SEy2mcB9opFMP5O1f2P4T2
	TAxv1g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhgnx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 30 Nov 2026 07:02:21 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b0a7cbf164so1493243a91.3
        for <op-tee@lists.trustedfirmware.org>; Sun, 29 Nov 2026 23:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022140; x=1796626940; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=ZyAUeSx+grPq3UMA0uP1vuf1KHDTXP+do3Q8lZ/BQRBoqNSJf84cnKY4tid6TB8w4h
         WMOB/pYdcoZ/6lIGU8OaQNgTULfnQO8zLDL//v94b0PUJEIB+yBEmdSO7a78NeK8I8RJ
         FHIfHYQlcLGQ77Tr+Bn5j9HuTegwscNuGf+BBCYEuU3IZpm1d/5fFsPUBY9PjrAieksB
         jDTYG7dljao/NXBgXdRACaQKHSXBUeRmlHPFy8nmhfZFu5fMaxxkQOQ6pMpJLCkPQoqk
         FVeqEKYRKWY+MLIcKUsVmE6+26fIhKV9EFZsNp2+XBZKdKBnoDqKBnV32h+Bu3x04PhQ
         ebSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022140; x=1796626940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qt/6vsbdBHwBPU/ush+PQ8T7ECkEitsCkapthL/a2H4=;
        b=1DP0/mI6DHzLNhyI1qR7WKXvIDi66l3vuD0D9DLzfBNADKoYCikZruO3ml1j8LiHGd
         bu8pi0jcdrdX4q52GAbCoS4atWLmOKLNjFP/KUS4cuJd02MO7s608pgNjNE/wGj+3J/D
         viVv5sCC5SuXm7CFj996J+ZLW6kwJwfyqzYxNlXDIG1c3x1kUaT/E4lZxI0aSCqhvyJq
         GzQ+5c3xMXUJwrlFI02wYP+PUFb61LhARXPvwXA0GVT/KfIugPxojyBsF8Dp2994+LjE
         XWQxWHRxO5/LR+icS2qijfQC67C0YBc5jjFSJ3uD9SoU1Mpjea2ge9r9vRGR2SM6RNO5
         jeHw==
X-Forwarded-Encrypted: i=1; AL+hErF4kj9jJTklyTfqQbz3mm/LVmIw+x4yUo0IbnGyxUAvLhguHKoHXelEIZpAooiCaRk/9Q4y0Ww=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z/cTKA1Mjd6O1MSV4uUGXASozhzf5KMbwpHds4t5HExpYjDaNms
	z8yjMIcm9IflPju80aQvDPfySTUBmaWfYjCjBExQn+8hc99fZIUMZTfZJWZA5ZbxY4mSgdmqfgj
	yKuWMejjJ5+QtwSHAZHPVfNdap4WpnCagcsCF3eLP2CV96ldbQzOYkAnDRlMhj5f4F/rRn9tL
X-Gm-Gg: AZFdTZfTM44OmufNjXeoJjeapR6qevEtFoL1J3zcfoFmi8gBYbBZ1gc2yNdlYxkLBYS
	M9Kq1Op3wrkCHNgHEIurA6yDyQw4a0SwDF1AmnnuLk+zx0Rq3Qi/wsycIFCi7vPAaDmG+qJ1KIq
	1iGgGtcYRJkO0eeeGtJcXNkeM0DeyeeHtkHKyHHU4uHOieIihagDzr2yQLtpCUseNTDrgwFSJcB
	pb6hsPs6pelgBzDTpFKsRd/W8giKMvchw1suEIPsBToRTQ0ZGHgsg1cLvVeR2nY/mCKHjHL2cv6
	XSlsU3KeHcVk/m1XVK7h3S0PBSFCxP0TkcdlTXQ1X0b9Cu9QrSZqzJBBdujQCd4bILmnWE84btk
	56YLcy78uHyoEidn312jP835pcgNPw98csciBcd4uCIfiwxKaa8ov9UY0bkm+ImS06deMkbTfgQ
	ijhj9k
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115720a91.44.1796022139770;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b41c959e14mr32115674a91.44.1796022139263;
        Sun, 29 Nov 2026 23:02:19 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm38099679a91.0.2026.11.29.23.02.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:02:18 -0800 (PST)
Message-ID: <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:32:14 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Jens Wiklander <jenswi@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX5a6Qhu/2fa4d
 fp7eCZB3PTapOe1M4Rfn7dPeV2PF+cOIf1FBkXwVRBb6064zt+LmE79QzrXRD9ssmI0vf+4+UHk
 WLnY9VYeudeJyA9NJlTg+3grnlKmpu+ECqQBmvmKgwG+ZyruN87Afk0wTC4yCcWGqF5kZyABwaL
 lcPWqOqhoKhMUpgE9Vpbd5k4/2zjtZM4DD3phlGW2nDhVSBuNy2Jy4G1rea0L4qcZuV1glDI6Km
 e48kSNupDfUN3oUkh2lBWI3PKx1JpkNfSVIRbBF14zYKV2bQJxYzc/h929SMrN5rKheUa92D9PX
 sSk6C2fEorKNTYQGQ0FtUmAWz+redQgMFpHt8m67Mv2IzdtK5EiY++Rgh6BLufJ8/53YbN1jk3d
 xWPJpDIhxvKFj02v9fN8jowdS8DzjRWxzvg8B28OvfnVgQ2I5DRMunSocfway/LDOsOmUSC9DY6
 mbeUxlQJGtwiv8BD1GA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX7VsNDFH5Mbrw
 F4rz3VgDZPBmGwP8R/EBoeIs4AEU+cseytUK/PGmL//zIoBB/hDyHmRlaZmo3zOyEDVSZpEG3p3
 5x+7qr/hi/xvxMTEmSmIGqf8gLqkthY=
X-Proofpoint-ORIG-GUID: _3NTxpGvpwXlFuPeaP0lx9EHR2pQb0nx
X-Proofpoint-GUID: _3NTxpGvpwXlFuPeaP0lx9EHR2pQb0nx
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d1f7d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.216.72:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,lists.trustedfirmware.org,ziepe.ca,kernel.org,gmx.de,oss.qualcomm.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 0F8E245274
X-Spamd-Bar: ------
Message-ID-Hash: JALQPIQSNMWWXDASMUKT5X6BZIMRZRKL
X-Message-ID-Hash: JALQPIQSNMWWXDASMUKT5X6BZIMRZRKL
X-MailFrom: kuldeep.singh@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>, Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/JALQPIQSNMWWXDASMUKT5X6BZIMRZRKL/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20-11-2026 16:23, Kuldeep Singh wrote:
> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> a non-secure SPI channel from the kernel. Arm's Base Boot Security
> Requirements (BBSR) v1.4 require that access to go through TrustZone
> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> Execution Environment (QTEE), which talks to the dTPM (or implements an
> fTPM) on the kernel's behalf.
> 
> This series adds a kernel driver for that TA, built on the QCOMTEE
> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> QTEE services.
> 
> This patch series functionally depends on below(first 5 changes specially)
> for qtee service discovery.
> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi Jens,
FYI, The dependent series[1] and this series both are now in ready to
pick state.

[1]
https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/

-- 
Regards
Kuldeep

