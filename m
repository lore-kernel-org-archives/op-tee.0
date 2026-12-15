Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D75A606A690
	for <op-tee@archiver.kernel.org>; Tue, 15 Dec 2026 10:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BlsMAU97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5Ae7cea
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id B798B5036B
	for <op-tee@archiver.kernel.org>; Tue, 15 Dec 2026 10:14:16 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BlsMAU97;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5Ae7cea;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 6D5D344F20
	for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 10:14:12 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nOTD1749263
	for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 10:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=; b=BlsMAU978OKLkD2c
	S1uhOpw8W46uyLaVofo+Z7g+/z+OjmWSzrAtFLftB6zEQ7yLTs2EELkv48etKFpD
	c+HeCAO1mfcslXggDh9aFTPprrD39DaTyV1lRUq2GHceFJQAznRf/ZmhIEvQj4/M
	GYlVmr0ElpT7GpEVmMkID1M7NPREHCZBernP+o6GZpW3g9YOxpQ9Rs8l6CMf14sL
	DFXjN+lYUxBE8DHLrrYSF29K+A1Q5QQyiYwCKFXBWplEWvm/bjQW7S6FpXNFTlD4
	nYOvRk6vdCDi4NvVU5D3UhWliyTVBifaEmW2In0jvTjaV1K2JJc8QlxEJ9OW+aXx
	cB39MQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0xce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 10:14:11 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so587895b3a.0
        for <op-tee@lists.trustedfirmware.org>; Tue, 15 Dec 2026 02:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329651; x=1797934451; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
        b=J5Ae7ceaEq0OFLNArmP2/03PBY7Lw1qz8TC0AcLRpGyJFnB/x4+Mbx0fwyTfNZste/
         HVKMj8lCDZa35CZ5ytt2eLARc3qwC7RYbp/MUQ7dgv2s5XUz4+bEvE97meCSowD9Q7n/
         69dZgpHe361cjfvv+illPeIA9FLgXyru0fnx/uI7t9X1qrdDs1eG/KL6eWtTg531zzX6
         e434btM5/oQQztCBaw/uB+rBDTt+pnlYv90HdiTQIxBcWQBe8Qok17Y4J9cscEB/VxDq
         1SdcyHwVFt1z09bPf9AyAXNKYnfpx//5Xb7f4Bbw3ig/arYNkGQBRpkzMhbX7Vu/bxVr
         +98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329651; x=1797934451;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
        b=M1SYFEYVYCYi/6QHunMiisrWBGqLjDQiR4MX4/aQiVyOSOYiyeIutngZCsO74euSjY
         0Ddei+xuRjIFD76I+su7YQ4OAtz/uo3OTV+VOOrdWvC7BZ1yBT5ZMpMTzwv1jmF/ZPVw
         +z6SSLAlcmbG+Y3FtNIGVLpZg+a+g2Tr0PCqOMz1BrJ5Nf1LjzitaMIbWgd7I6Rme4A5
         84yXCxWyQFS6Tafih5NXgVKXuZqC3Tg/5fhj+7yFhd6wYSAyLug6ZD977IhYga8ljNPa
         gz0H0Ol0Aps9Zv54ehxjXycKUn5337wD5R3a/MWiv7kqtymtvZcuQ75B+Qb1TnmdeUvw
         f+IQ==
X-Forwarded-Encrypted: i=1; AL+hErGZoEO1jk0zRo4mefwXBFW2hXsSQ2d49PfNDWz3JTflNYBuvasC0I+TQqFC1oJIpgqxRirb8+g=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uE/yTwXrP/b3ab2/vkK817cj1fdsIP3Z+6LvVBMp5vJmMaUrO/N
	dC3Ye57LuzH231bfEpCXXaXHUSXz4lbT3QYVTafmVVoFuq7fDFYtcTPoNSJhUg5au9w4qkXbTRr
	aodymYoh1x8JwWQbeco1rJSwzcwhj7HWlIfWoF9CVfB2CDDiVHiDADwoEEVHH/hxH7nSivrct
X-Gm-Gg: AZFdTZcA4TnqKfs2WGIEDoF/oTfemusePRufdHTOv0lurNoW1Q0MxfTuq3l4RTt5NMy
	vpMmJg9ycC9XObjGsM2nInielP1wv+uV27OyOBpBHLv0OkBJFOaYNOKIlo6Hk8XxxsI9Q9OUvdv
	wcL+/MXVnNixHgL6xRNp5dBErJ4Tz6Gl1lOof4POAi7kePs6rrZlhHUEh6PKovZv8wsz33CxGJS
	REDu4fteoBxGSuwbn3S7TjssqUpYfbe3FJx2si1DSUX0h0PZ0Y6Ppl0cyouKqPkZmnM+vgWiY11
	jDfdfaQzkchoVr1Dy1s1fPYVi1ehXpGYcsZTHeh04yVRTiC8KLZntoQlpvTLm43jzZWzcT0VYsR
	GrxkFyz5cOIhar+FmkAKSECDSwJcVZzv/MbRHHYI+zJsty5fsJz+zG/FvyGAATbsgHx8jTU3Rpd
	u5vyiLhLtPuTo=
X-Received: by 2002:a05:6a00:4c19:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8e9ea8c0e7dmr7264169b3a.34.1797329650923;
        Tue, 15 Dec 2026 02:14:10 -0800 (PST)
X-Received: by 2002:a05:6a00:4c19:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8e9ea8c0e7dmr7264147b3a.34.1797329650436;
        Tue, 15 Dec 2026 02:14:10 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a598d4fsm1546280b3a.47.2026.12.15.02.14.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:14:09 -0800 (PST)
Message-ID: <6c640143-ffd0-4a8b-8414-b1aba7284887@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:44:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 6/7] firmware: qcom: Add support for TEE based EFI-var
 client driver
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com>
 <20261105-qcom_uefisecapp_migrate_qcomtee-v6-6-c7d68ce05c51@oss.qualcomm.com>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <20261105-qcom_uefisecapp_migrate_qcomtee-v6-6-c7d68ce05c51@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2112f3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wuJEmGSlvSTsvW3_EgEA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXwIXSHtR7nbIA
 ao4IIsOVTAmyXGiVKzlCKkOs/wiawZBUgP+wihomKway6GVjgWQXG34aNs365sj6sQMF4SeenYE
 3nyqbvz3R5EB0c/lhX0sMY6fJ2cNoYT5Y6uIygMKIMeKe+CBBWPm67WGH5moTijxH6MgGao0UGo
 hqur+ufhme7jBQhTqfZap6+b1xY5TyrVNe7WwgYtrTZkLl7mUKMxFb3UQ34clynaaGCa1u7G557
 WGcK9n33btp95+wCYkZV9qzHqGbjE8b/jKLdNGcj+80CmPoyBjTvGf6hdFAuXrQfwGg26k99uQ0
 7Qw/LIi4/S29DZmxr5GLgBvcMriDOB9ULscM5jzDx21G9/5d+1DPAvWodI+2bkrVblp6m5+lIX6
 5Cp/XAHBPv+7k0gLcULl2JTqI9MFug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX2sTb1OVoM8zW
 /8sKtWzQFVU/r5025oV/Qo4eKG/WeEzkUPBw1lRi9uk2TM8ceDl2IlfdSKxuki5u4heFqGQVqjF
 6+lqAbM5/s5AVdcXYtVV9cbRTt1Q1ak=
X-Proofpoint-GUID: 6OcA2os-WjF1TAwl8vfJFr29EPhkoCb8
X-Proofpoint-ORIG-GUID: 6OcA2os-WjF1TAwl8vfJFr29EPhkoCb8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150040
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	HAS_ORG_HEADER(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DNSWL_BLOCKED(0.00)[202.46.22.19:received,209.85.210.199:received];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 6D5D344F20
X-Spamd-Bar: ------
Message-ID-Hash: VKGVAFZIFVVR2AVVVMGY5LDH5VDHLOU4
X-Message-ID-Hash: VKGVAFZIFVVR2AVVVMGY5LDH5VDHLOU4
X-MailFrom: harshal.dev@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Basant Kumar <basantk@qti.qualcomm.com>, Apurupa Pattapu <apurupa@qti.qualcomm.com>, Arun Kumar Neelakantam <aneelaka@qti.qualcomm.com>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, Jens Wiklander <jens.wiklander@oss.qualcomm.com>, Sumit Garg <sumit.garg@kernel.org>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/VKGVAFZIFVVR2AVVVMGY5LDH5VDHLOU4/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Amir and Dmitry,

On 05-11-2026 04:44 pm, Harshal Dev wrote:
> On Qualcomm SoC based platforms, UEFI stores EFI variables within the
> Replay Protected Memory Block (RPMB) located within either the UFS,
> eMMC or SPI-NOR storage. The RPMB key which is one-time programmed into
> the storage controller to allow authentication of the RPMB frames is
> generated by and only available to the Qualcomm Trusted Execution
> Environment (QTEE).
> 
> The legacy QSEECOM protocol used for communicating with the QTEE is
> deprecated and replaced with the use-case agnostic SMCInvoke protocol
> starting with the Qualcomm SM8x50 series. On platforms where the QSEECOM
> driver still probes, it does not support a listener interface with QTEE
> to enable writing of non-volatile EFI variables to the RPMB for UFS and
> eMMC storage.
> Therefore on such platforms, a TEE client driver which communicates with
> QTEE via the SMCInvoke protocol implemented by the QCOMTEE driver (and
> registered with the TEE subsystem) must be used to update such EFI
> variables.
> 
> Add support for a TEE based uefisecapp client driver which installs efivar
> operations after obtaining an object reference to the uefisecapp service.
> This enables the kernel/user-space to access or modify both volatile EFI
> variables stored by the Secure Application (in-memory) and non-volatile
> ones stored within RPMB.
> 
> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
> ---
>  MAINTAINERS                                 |   6 +
>  drivers/firmware/qcom/Kconfig               |  31 ++
>  drivers/firmware/qcom/Makefile              |   1 +
>  drivers/firmware/qcom/qcom_tee_uefisecapp.c | 654 ++++++++++++++++++++++++++++
>  4 files changed, 692 insertions(+)
> 

[...]

> diff --git a/drivers/firmware/qcom/qcom_tee_uefisecapp.c b/drivers/firmware/qcom/qcom_tee_uefisecapp.c
> new file mode 100644
> index 000000000000..2d04ec44367e
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_tee_uefisecapp.c
> @@ -0,0 +1,654 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/efi.h>
> +#include <linux/tee.h>
> +#include <linux/tee_drv.h>
> +#include <linux/ucs2_string.h>
> +

[...]

> +static void qcomtee_uefisecapp_remove(struct tee_client_device *tee_dev)
> +{
> +	efivars_unregister(&uefisec_app.efivars);

As discussed in the preview v5 of this series, I have sent out a suggested fix
to deal with the scenario of efivars_unregister() returning -EINTR causing the
__efivar->ops to become dangling pointers.

https://lore.kernel.org/all/20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com/

For the issue of efivar_lock() not checking if __efivars is NULL, a fix has already
landed as part of v7.4:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/drivers/firmware/efi/vars.c?id=8f8dc0d419fba286722611dae31119c48280c319

Do let me know if you have any further concerns with this patch.

Regards,
Harshal

