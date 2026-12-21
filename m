Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C6260B3751
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=amuK/4L8
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id EDFE445524
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:31 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dtfI+lmW;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=amuK/4L8;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 9F61540AB7
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 17:37:27 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQQEt3777275
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 17:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=; b=dtfI+lmWY8ZL0cry
	Ghi0Q9htPsB3jnr0BhdLPoFjCjvae2OqwU/2ymFtzeQc/h7/GAPgUYfnDyX+htA1
	hEBFUAPSKHMcWg/QMrUvChN4UCCbaA2JKR2AMsbfDHKUBudlKM/zlUncAhb2fBva
	fxLkvFFpBwAFnKEXlCZ8bM/hYXvLu4fo9Nk1A5U4FiNfgwSbz2K37kWeMho7kFPP
	AfS/62xs5zaF9akLi1C7CJ6NHNb74xMVpTQnqhkb+wHzr5uMSEwDnLgjiPTswgeq
	mZftoEBT1MUNk2EsjabCx17JXx46ij6qCAg+FMwlck7zOe2W1vI7/yTuSApTNEjX
	ZgH34A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s0n5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 17:37:26 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so177179b3a.1
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 09:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797874645; x=1798479445; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=amuK/4L8GnVH4m1xC3mDL6S9rML8T5eRdM1GtdZ00J6elFJx/IzkGbQBcW7aEzrW68
         /BQzCYrWctMJRnsypk8TX6P5V5yUcjMAPRtOnPZX5ZpWM25NXgSkdnb4DO946NeyHEA6
         oLDvDJ3DcoUAV6FrpXVX+ZNyINcHLgw3x+4PS2ZlAkO71axd6vtP3mxDMFccIG7S0uvh
         ErDtHjQrw+wVp/M87IKBWYIuH28NLwYlX7S0r9Z7p5eAw3r4ij3EbNsZAAeQHZNGKaqw
         q7XRwqdbck7kW1Je6eFS9t6vRJQZc2P2To8bZNOmEaCM/0+ninJfzFM/Yo0rK3T0exq+
         wxgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874645; x=1798479445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxBlWx7pl1u8IW3Tpiqmo0eV/L4t/4dLIE6Z+0vHuNo=;
        b=xrSK8GsHPzSu+jnodNn/sUg6tRopgLbbBW+AuIJUgU9i2z1Sy3IncwZFSTYPbou3e2
         2OsJBpNG2qiTj/t+wfsyoKNaUFEiqOJpMZ/ew8Iizot4EzIV1sEZMMQSsD3Kz4zHPqFq
         VJlNGIPVNd3S2qUX8Ek6N3keLVMLfCl3iXYtp+yZISovyWlV1ilxUdzHfz/f46KByQaH
         LnpgnW3BwhPJIIOXafByqJKPhCb8LDtkvw2ZkpbTURxSVXlTYzzyUjwt+ZCu2+Dw6sx2
         dBL3QgF3okTz+i6JkpSyxOmPzpKjXLTZP5VoVE7AQhBzTM/TV6z5IPdsoTKEtLNd2WsJ
         NLIg==
X-Forwarded-Encrypted: i=1; AL+hErGiJfpLE7FSLKb3spKX6N+OHX+hSFNRCYaPaeaaL9hK3V1h1ofOPheNyKvH4UjaYC/08MtvRNA=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uHw5czPys6Tu+uWDb6e8zY/a7gzx+57rxl+q5R0CXS9JM0xtDe+
	0a3tm7iO7bDualLgyKTNKyVrxC7O7eDSetCLxcOtfL/W4eoAmIaloJn/fzbG7dIIBb43StxOmf8
	XhkjCyKvTnfUiSCZSssmHGLa6mcaiwP7FZME590SSAUiEYCvhdTjJOc96o9UQ6/1k7RfXe5bH
X-Gm-Gg: AZFdTZfFfTc17V3glnGf7/Z/yCvrlUVP3Vja2bzawZipYGlWiyIFXzWTc4PMwKPBc9J
	tbZdyE+aKL1sRSM8rPp6LBHwldHTP9JBwwdLJAxYQC0sptCkuP1RwHptMD+2FHg2jFgVDXb7IPM
	v09sGQsPEkE8KZgj6zxes8w38HFu6AzOMTAQBrgwarvl/vKdZUFxxA6/Zab6/Q8JeHqr6tQ/Wh8
	MtrMnTWEjMp3htgNqtMEXsDtKjeNfSyzibareoJysJTVmLn5bFceA88U4TS0oGffschE5O63+S8
	DX4TTE/fflTd+5tw4ke/8A0AIgK5qApfdHIaz0VV2lklieqHWAQaQJAHmTkdtrdc90om/uLk55h
	3wwYM5lP82Nw6/xx1vukjNuOrZGUtBZSvKmTBaEczwtQkfKmrxWn8vRq9ra4+8XyxQggYjYl8Qm
	fbJV9EqNmkSWSC
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3691945ad.22.1797874645495;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
X-Received: by 2002:a17:902:cec7:b0:2f7:2bd5:6de5 with SMTP id d9443c01a7336-2f7655f4961mr3691825ad.22.1797874645000;
        Mon, 21 Dec 2026 09:37:25 -0800 (PST)
Received: from [192.168.0.3] ([183.83.139.46])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm51208925ad.0.2026.12.21.09.37.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:37:24 -0800 (PST)
Message-ID: <d49db4c4-3de8-4ab4-9f8e-cdca61fba1e3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:07:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
 <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX68s8P5wL4oGh
 Ysv2r8kIv5WsUYLo1etpzzXq5mDBue43d4eTijT8DEBjWipKKoZXesd2wesCq3DJwPfr03at9Y6
 UbwIypuymlro5Q9WoEIGVjbLBtyT/8PwrqN5tsPayyV7JCeWRNoj86VBL1fnYpSXA2gDQfIQD5z
 cd4sk2dY+5GJzqANsmjht1lYs2WTlv9OeUfIY1dZrQOVR5BZ/W91HZou9UaKSQrcLVnfmW/ZKQ3
 0dPoWYs8F4IuClBFeJsu3uU9ZRmATM57ujT5o2PpO4FCBZGjDUODb4PVsMc+rzhXCjyzJi51kZf
 b81yC5xr6CWUyT0AESunCBgVNKBVZrVNXvJGyZ5CCMs9s+5hJtpfzN36WBHkjnXFvHw5xpmwqlF
 6coz1+Q/+uLMhIp50lBnJzsmZGCsCSmDhbAxS0QhEp1y+dOQ+xUgJ0gzUc0QSdLhvV+nvIqCW33
 nE0UObRba98nrEuhCUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX8p/2ZRyNn0PN
 9TzzRkV6YVEeLPHBLU75ffgdoOzbvB0XkhT6yqjj+Fded0Vxtp9Ca6uF2tfmC9e4Kfu2VW/6+RG
 SA5IHpXA3gzWLPe0j0+2soULpQ6Z8sk=
X-Proofpoint-ORIG-GUID: bvbxOGq6VZfvfiWeZk73DnqMmy1jpqMF
X-Proofpoint-GUID: bvbxOGq6VZfvfiWeZk73DnqMmy1jpqMF
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2963d6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=aiMV9DSWfJWmi0JvkpZIlw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VeEq6VHES1BVyvH2O-YA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.10 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[qualcomm.com:dkim];
	NEURAL_HAM(-0.00)[-0.993];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.210.199:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca,vger.kernel.org,lists.trustedfirmware.org];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 9F61540AB7
X-Spamd-Bar: ----
Message-ID-Hash: 6Q42EOFUT6BVPQM2BXFUNV6XAPOLSGYR
X-Message-ID-Hash: 6Q42EOFUT6BVPQM2BXFUNV6XAPOLSGYR
X-MailFrom: kuldeep.singh@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/6Q42EOFUT6BVPQM2BXFUNV6XAPOLSGYR/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21-12-2026 21:11, Dmitry Baryshkov wrote:
> On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
>> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
>> a non-secure SPI channel from the kernel. Arm's Base Boot Security
>> Requirements (BBSR) v1.4 require that access to go through TrustZone
>> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
>> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
>> Execution Environment (QTEE), which talks to the dTPM (or implements an
>> fTPM) on the kernel's behalf.
>>
>> This series adds a kernel driver for that TA, built on the QCOMTEE
>> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
>> QTEE services.
>>
>> This patch series functionally depends on below(first 5 changes specially)
>> for qtee service discovery.
>> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> Tested on Glymur-crd target with tpm2-tools utility.
> 
> Please mention, does it work with the standard WP firmware? Would it
> work on the COTS Glymur laptops?
This series is based on qcomtee mink-ipc based communication and not for
COTS glymur laptops(which is qseecom based). This is something I am
going to work and will post series by end of next month probably.
I think we had offline discussion also on this and to support TPM on
COTS glymur is in my radar :)

-- 
Regards
Kuldeep

