Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD18E606A33A
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSgKpf8m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifxrZBTq
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 2722E4D9CC
	for <op-tee@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:13 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSgKpf8m;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifxrZBTq;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 486E140AB7
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:08 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UxGO1144818
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QYv4VgIxpxY77XUsm8RZ6x
	Xc7WEughMjZItKxuGNSn0=; b=cSgKpf8mjIWBeaErwXMxpRKsBGEC9roBAuW0tb
	0NE2sC+oT7YJ3uJgrbX3Kyndpe/GovLwpoDBSVnjVn8vaRTA+I4tBXT/TweSgvcT
	tHLEC22KbMykS9l8YvJoPDppjb4IEFTusbi4lDr1dZ7/blSiCZMxuBifIYr/hhS/
	eZ6/fIWQFDQ5Apj5h9G7O2lz+uuVPXIrwhAPJiyZGQgbvDa6Z3gxDxXA7LFuC4qx
	lcRj6fi9WWlKcas8Vu60KjGCNYdk2zVRfFcXhXkcXjnul2gpzAYsNSpMiurYnWEc
	C0yCcD24lIA6TIwe+Yxx6fvjBQuuNX4nZbxBmpFHQPX+KyqQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnhgqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 06:38:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so6067165ad.2
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 22:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921486; x=1798526286; darn=lists.trustedfirmware.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
        b=ifxrZBTqRgv80nlLPLQ0v4ikvi14ToA2SxeBGtYHfTDlFCfUNwBGUbQZ3VrE1ZGM6A
         +GKlZL6lDNLw+/ccGqwTYm+C4ZEe8PsmFbMoxkly3d/4cOEz3zQnWDIlqUr4N2NgeFiN
         EZe9Th0nxjdTwmIIHXPokVbP8llF1wW+Sje41vX4pa3BqYxNEbNbmBP3ZkTMDFA++VWo
         q5/Y9DUI4FAgPxEYaE0TxbN7uoDR6mtrYdz3/9IJ+fBj0XGCw7a9sqBLvPgJ9txQL2pr
         H/NvCPiXKeAXCDqxI+uQU+ZEiRhj5ptfeQLUjvhJLUq95Iw6RiCl5PjbVyRg0k/nh5sD
         /slQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921486; x=1798526286;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QYv4VgIxpxY77XUsm8RZ6xXc7WEughMjZItKxuGNSn0=;
        b=b2PmT4qvl9OZh3c95EplIKArD55pm3udwTn2ENnrNaxbVGilf2zKJptyghCxLP15S/
         S/XwaDMTA0zdJ9K61mzdhEGqD0DWvmAZ9xD7zcsbFQOn108wJF8brEuLJB45FnNfADEd
         YouWnc+lMH9F8ahpj/3RbDbo6sGL842LkkaHtMlf4ZfbtTmJXcB0pBsOuwDnvrD0cZBF
         mxDZWaYZtgB4d11NeNyyCGoOZZA7N2uYeQScn/koU3JLDWjYCh0A/JskXYdA5d7IpbvM
         u8AW5qU09u1fBi/8+h+aAuUxo51hN/8IhMcgNERibhGLBgxgnvqJxijpB0RzSti2qtmh
         J6MA==
X-Forwarded-Encrypted: i=1; AL+hErE/bbMhJibgbzwnVfXDQnlWrw4zAtHxhyipSguk6SzBCGMwBqlFvP/dbupS84faM+z+0VadQrw=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uFwihfygbBqHgsnX3shjkemcl+PfrRWR8nAnyEtmMpySbThe+HK
	0wZHQlQr+G7gc3Ni29FTQg7uSCME9kLy06CKbTs/3D/s2ASn691b69Z9J7kLvFjsJ0PLnpG8Gry
	KSYi5F9TcoxbUsyv43uugOvTXnGeGDdhIoEH45ZDde8kt/5ygFm1H5JQrVciKZX9a2hxiHoVt
X-Gm-Gg: AZFdTZfGr9YzkFgg1R4j3vLJ8jGM+5Ct8GgLlhzgsbQk4usoA+uP9elVRHY0h7kMMhQ
	X0PQZiJvdyDe1SJ65Pdxz2a9NzzDv+chnGD1UBFsbey6RgVc8UdKmFJ0Vs6Xd8b2MyzVI9UcrrU
	AvPDJmJsX8doxq++fBkjhc/B7mpIbi5X3lBQ+KlNqPIZZaFatOfk/Y4dh8bCX6RbFEqpi7SSgym
	nBSZJ0KKgYaC13NKi9fruxg7Mji7NAxn2DouoVip4KoiKNb4SAteXwimzMPXlLX38747oXF5v4V
	jZHlpJ/TXyuXUP6XDOy8tDIDB1yMSlpFbHkRMYqNOePos7WHYvfOUrLSRTTysSPEePYbDwcbVoo
	gnfg2g+IuvsjT3J6RQSzvl0+xL/HAFGu4vGonRCWnvcCwTaeD3hLaJRun14Om2JyubculcyQyTG
	J4cJDgBwC3gw==
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr8678805ad.15.1797921485825;
        Mon, 21 Dec 2026 22:38:05 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f7:672d:bc79 with SMTP id d9443c01a7336-2f77210e773mr8678585ad.15.1797921484936;
        Mon, 21 Dec 2026 22:38:04 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:04 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Add support for a TEE agnostic Inline Crypto Engine
 service
Date: Tue, 22 Dec 2026 12:07:42 +0530
Message-Id: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALYaKmsC/33NwQ6CMAwG4FcxO1uyjTAzT76H8dCNAk0EdMNFQ
 3h3BxcvxB6a/H/Sr7OIFJiiOB9mEShx5HHIoTwehO9waAm4zlloqY2SWgF7gp7bgBPBRAQxecD
 K18ZWFqk0Il8+AjX83tTrLeeO4zSGz/YkqbX97yUFEpwsK0cnRCfxMsZYPF9492PfF3mJlU36R
 +XZp3SmtK2VbYy3Gt0OtSzLFy7qvA8IAQAA
X-Change-ID: 20261021-ice-migrate-tee-svc-a5cd6959ae36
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=5642;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=N2jm/jGSeEYBuo/bhBh/Gv8qAHp9jXiV6mpXKRTrw6A=;
 b=bGtW+AQmg/Hr9x6x+UKFlBYqs7F9pw6lqyUuXIqbP8YaVHEqMHVqurbT0+/Vr5hvVX/nEORc5
 Ubxme8BmT5WDohZfWx9nLSVStlcrohjTf039efkJy72NqWGiQz4sFfy
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-ORIG-GUID: I2CAPORUoqqjbIaYsKTqZP6Ykkb7Gnxw
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a1ace cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=_EMmJvYMAAAA:8 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MJGvSnhcwvcWZwP2DPsA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=emCv1hD2LFd8cNRmW21v:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXxi9dwAVg1+Fh
 B9Aj2PZK0hTGDPa10rm/12Sx2skLDFzLn4y1Tps5ZP7kYVE4hbZQATy6/REVQYdXj8J6pTPNLA3
 KXZytiQ6qoCdfZS9NB4iGOi3a6S3Q0U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX9gKa1WdaK3Jd
 +Clde5x0a4Ycm7lKrSjwdAVea8tOklCW3pXz3jwjLA4hMTD6QAuOWoAqqha+raQc+ABpxdH0EwP
 7ZUx40Ud8xDcr0O3VrOQs1WHADUOGJOeVpFXxttZsGCYw4+ISIh8mcvYAnukBfrfk1LDZGLSnzB
 8uv667uVZfdfdyBFGCy/N57Gd1JRGcjtaFuFDNQhYgV7Nq8OVC8+Bt7qVadRRe5M5qwF3gjq8Pw
 8LWJfds7Rn93qq9Y3ARM+ub4PJhFnx85ftn3bYNejRCZVUFVNA8G6R5DaE9zVnkbog6f2uN7INj
 86PrZ5wGSKhZPmYA9rc5yVt4YppyKrAWrezb86X8Ewc7hyg9ul8+t7/y79Q7iwzXiqBKsE6r0bZ
 4ro+AgRVSt/sfj2epWchVTW30XQmFkW+9Be/0ReNl70Ao4Z4Q7PNLtNvnNbtdZaTIbOKc9olh3G
 EVs+CVGNNOFS6OG6JJg==
X-Proofpoint-GUID: I2CAPORUoqqjbIaYsKTqZP6Ykkb7Gnxw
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
	NEURAL_HAM(-0.00)[-0.966];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.214.197:received];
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
X-Rspamd-Queue-Id: 486E140AB7
X-Spamd-Bar: ----
Message-ID-Hash: FOSZJUVLIKZMH2DJBBZLOITUKSVOYUQ4
X-Message-ID-Hash: FOSZJUVLIKZMH2DJBBZLOITUKSVOYUQ4
X-MailFrom: harshal.dev@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org, Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/FOSZJUVLIKZMH2DJBBZLOITUKSVOYUQ4/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qualcomm platforms such as the IQ-9075 EVK now boot with both Qualcomm Trusted
Execution Environment (QTEE) and OP-TEE [1]. However, the Qualcomm Inline
Crypto Engine (ICE) driver currently only makes SCM calls into QTEE. With the
arrival of ICE support on OPTEE [2,3] for Qualcomm platforms, there is a need
for TrustZone (TZ) agnostic APIs which re-direct the call to the correct TZ at
runtime to request programming of the secure interfaces on the ICE hardware
block.
    
This patch series adds such TZ agnostic APIs to the ICE driver for requesting
secure services from either QTEE or OP-TEE depending on whether an SCM driver
back-end or a TEE client driver back-end is available at runtime.

The ICE driver is an independent platform driver which polls on the
availability of a TEE interface (SCM driver) before checking if the ICE secure
service is supported by QTEE by querying qcom_scm_is_available(). The TEE
subsystem currently does not provide any equivalent function for querying the
availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have probed.
Thus, this series also adds support for a tee_find_device() function to the TEE
subsystem to enable drivers such as ICE to query the availability of a particular
TEE interface. Without the introduction of tee_find_device() the ICE driver
would indefinitely defer probe until the OPTEE ICE Pseudo TA becomes available
on the TEE bus implying that for OPTEE builds without the ICE PTA enabled, the
dependent UFS/SDHC storage driver will fail to come online.

The TEE bus based client driver for ICE introduced in this series has an ABI
with OP-TEE that is 1-1 identical with the SCM driver's ICE ABI with QTEE.
This is because both TEEs implement logically similar drivers with the exception
that OP-TEE currently does not have Hardware Key Manager v2 support and so the
inline encryption functionality with OP-TEE is currently limited to Qualcomm
platforms with only Hardware Key Manager v1.

Validation:
This series has been validated by attempting file system encryption via the
fscrypt tool on LeMans IQ-9075 EVK device which boots with OP-TEE and Kodiak
Rb3Gen2 device which boots with QTEE.

Merge Strategy:
All patches in this series except one touch Qualcomm firmware and soc drivers.
Hence, it should go via the QCOM-SoC tree. Request the TEE subsystem maintainers
to provide an Acknowledgement for this.

[1] https://ldts.github.io/qcom-buildroot/index.html
[2] https://github.com/OP-TEE/optee_os/pull/7906 (In review)
[3] https://github.com/OP-TEE/optee_os/pull/8137 (Draft, depends on PR#7906)

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
Changes in v3:
- Removed circular dependency between ICE and ICE_TEE_SERVICE driver by
  directly exporting the required functions from ICE_TEE_SERVICE.
- Dropped patches 2 and 6 which introduced function pointer registration
  to qcom_scm and created circular dependency.
- Removed module_platform_driver() from qcom_ice_tee.c to avoid breaking
  modular builds.
- Fixed qcom_ice_tz_is_available() to use || instead of & which could have
  broken ICE on platforms with QTEE.
- Moved away from registering "optee" device on the platform bus via a
  tee_platform_device_register() API since it wasn't an acceptable
  abstraction and wasn't compatible with FF-A ABI.
- Introduced tee_find_device() function to the TEE subsystem to query the
  availability of a particular TEE back-end device.
- Updated qcom_ice_tee_wrapped_key_call() to avoid repeated tee_shm_va()
  calls and double clearing of out_buf.
- Link to v2: https://lore.kernel.org/r/20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com

Changes in v2:
- Merged the furnctionality of the middleware ICE service into the ICE
  driver as requested by Eric.
- Introduced tee_platform_device_register() to fix the issue of indefinite
  probe defer in the ICE driver when ICE PTA is not enabled in OPTEE as
  pointed out by Eric.
- Fixed type "Psuedo" in ICE TEE back-end commit.
- Fixed space based indentation with tab in ICE back-end Kconfig.
- Ensure tee_shm_get_va() failure is checked and ERR_PTR() returned.
- Validate out_shm size everywhere in qcom_ice_tee.c
- Zero the memory holding the key when TEE invoke call fails.
- Check failure from qcom_ice_tz_ops_register() during probe.
- Cross-check out_size and lt_key_size in qcom_ice_tee_generate_key().
- Always return 0 when qcom_ice_tee_probe() is success.
- Did not collect tags from Abel since significant rework undertaken.
- Link to v1: https://lore.kernel.org/r/20261021-ice-migrate-tee-svc-v1-0-b035be7aab0a@oss.qualcomm.com

---
Harshal Dev (3):
      drivers: tee: Add tee_find_device() to check for a TEE dev
      firmware: qcom: Add a TEE bus based ICE back-end
      soc: qcom: ice: Migrate to the TZ agnostic ICE APIs

 MAINTAINERS                                |   8 +
 drivers/firmware/qcom/Kconfig              |  10 +
 drivers/firmware/qcom/Makefile             |   1 +
 drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
 drivers/soc/qcom/Kconfig                   |   1 +
 drivers/soc/qcom/ice.c                     | 142 +++++++++--
 drivers/tee/tee_core.c                     |  18 ++
 include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
 include/linux/tee_drv.h                    |  17 ++
 9 files changed, 604 insertions(+), 21 deletions(-)
---
base-commit: 8f7df005a7564bd7ffa75da9c3085d5b996f1e16
change-id: 20261021-ice-migrate-tee-svc-a5cd6959ae36

Best regards,
-- 
Harshal Dev <harshal.dev@oss.qualcomm.com>

