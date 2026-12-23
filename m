Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62025606A31A
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 06:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmRmmgp1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQtWtlHD
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id A820945495
	for <op-tee@archiver.kernel.org>; Wed, 23 Dec 2026 06:24:12 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmRmmgp1;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQtWtlHD;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 0A16345495
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 06:23:58 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Ks61584868
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 06:23:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q+8tT+/pWs39+5IiXvT07oxzM05o9oWYXj1luUwkWFI=; b=WmRmmgp14WswnxSM
	r6/SGc5bX8dXioOIHE8uPVvuhMsZhYhJIB2MXZWym3Nmed7sCg9ZWxkBou6ZKZpX
	puNs0SNl3/XbGB+y08JR9vc/N44rMFOO+Ifo+OWQ2rNGMuP7Eztu7DCDYgXNcgnD
	UldLVuJh3Uiyw6bowyneGx7AyijiReC2F1V7dJLWAHDk3PipwEm6ZRmLlt4ZH2yk
	oxoahvR2QKyjk2x7P8/7oGQp6qRz2KMlXH90wiYmV9JYp7+v/nOl+7KemGehm65l
	v8Cq0kif/Ztc4BqVB0ndpguFn14rVnA8HzH4WXxlPwNi1v1nAlW9WxklC33K1u3K
	1eB+kA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacabyr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Wed, 23 Dec 2026 06:23:57 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1272148b3a.2
        for <op-tee@lists.trustedfirmware.org>; Tue, 22 Dec 2026 22:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798007037; x=1798611837; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q+8tT+/pWs39+5IiXvT07oxzM05o9oWYXj1luUwkWFI=;
        b=aQtWtlHD75lvbQz3E5uuZhh7FZ2RgK2DTubCNTzpk2/l/wuhyzeXzrNqEJ1TMla2NA
         t3tVDEH3fthXRjC14BTcC0OMN+6moYv4NHl0uUEXBFrFjQ3yVIcrKRDuPo1/kupa6EbH
         1AIfxtngtWu5FSV35NqFRGxDMdMLWVoFsIZRD6CCb95BzTx+tbFv0X/A6HHiKNLyC0BJ
         xPDxfZ/AgnZRs6h47dab/TWBv+Evm481c0DjwdkUHDV7avFnaq0o8Buf+6Ygyq2gIx+B
         OmnxNPPYKgpnuqI9kPtIt9VmHWhTvIxsqG+6fmlCEETfK3PYVU7cW34RU4ekaWOZ3zIs
         EEGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007037; x=1798611837;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q+8tT+/pWs39+5IiXvT07oxzM05o9oWYXj1luUwkWFI=;
        b=OX5aeGOu5X2mwusGOx0TJJGhybvkYwjCTqDuyudxoHx+RoRZoUJhwzJeFFBvIQv799
         nze+yvYB1DahGXTYqRXQrVp2pXA6Q0SgMVnzp6IoGvs/ioH4bXBlK/LvdgYa2bYRpfKr
         fGUhz5LJof7O8KWlNobu057AMOHBwxu84vlYpdF9/JFgNHMrQ3Jv2H3GrKC9VFLahj12
         xv+O6di5mzpPyiga4eBzTPAfEDc6ze2uDjtsqyTbYWyBcAXaXIEoZYxQBniTYOQpWm1a
         5BzXAQA19kMgU4Aafw6mrz/yqtrqqdNVuQP2s7f6N0xCwV5kOTLvehYB9s0DsgQaqo4T
         0f2g==
X-Forwarded-Encrypted: i=1; AL+hErGByQnTpryvDZI/Jb8cNLZ7DuJyZaTcwxNRI/bX48rGGp4On1krUexT3gpphzbkeGIoBeNNKcM=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uEFkz6EXRQdNTfzc1UdAM2rDulNwHp9CT17CoLGvCcVkcxahnpV
	ZeFSBLw8+0CCbGRGHbla3fUbDE571ZEA8hwIsJIl4a7H1lWdw2OBOvLkkSAH6SFzh7Jvy1lGl3g
	7HY8VRUH5tLBzrpzP9lxeJfjZJq/HfHU1/S9jQC7xhYfQXgqE4CkX8ISWH3lTul1AvfCU2y3U
X-Gm-Gg: AZFdTZe1hx8F+4DHgVM87rzG549UyjGDLN8Am2ZzsJx1RwlGgwHAy1w2HwqFBsErutl
	DCjSx7k6b/vtmt0bYbw10dcOUhaUwb28pumm123GvuKJsZy0sO0stu8da7PTslSIj4j5fMhC5Mf
	uXw9gV2QRtnvPmck2v5TMQcO6JXquyLnJLINBVW8nINQb1KzGROsZMbYyj2Luvg1/XzWTzRzKKd
	2t90OzKQYt9Tmb66dsmv49HTONACoQ5GgGvbjCtJLRCZICqV1OGtRMPQF4c7KR2y1JvlZIUsVYX
	pRXoSNAsXmntmmE1Za71p5yYwPuh7aTo+pPNU3+dvJUhaQvqXColQ5VT6MYc+bQAEUsYEkTFAAZ
	WL8a1F21/dpiucWu8I531JTljUgJ8fg72R8rdvod67n26qxxdEzRHBn2vOdIwvIk+0B/m0voPkm
	UpSUiY/kLY1Q==
X-Received: by 2002:a05:6a00:4214:b0:8e3:8263:7cd9 with SMTP id d2e1a72fcca58-8f274d9ea17mr3713598b3a.15.1798007036752;
        Tue, 22 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4214:b0:8e3:8263:7cd9 with SMTP id d2e1a72fcca58-8f274d9ea17mr3713578b3a.15.1798007036102;
        Tue, 22 Dec 2026 22:23:56 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm9961918b3a.23.2026.12.22.22.23.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 22:23:55 -0800 (PST)
Message-ID: <85ada4e3-e0b6-41a9-a851-3d1bf4e057c1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:53:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] Add support for a TEE agnostic Inline Crypto
 Engine service
To: Eric Biggers <ebiggers@kernel.org>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
 <20261222214640.GD1103432@google.com>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <20261222214640.GD1103432@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BYHAWEZguG_oNzE1wUr4QTYYW_oecfSa
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b68fd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=_EMmJvYMAAAA:8 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=0JFt0dRqzOEzqAnLYVwA:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=emCv1hD2LFd8cNRmW21v:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfXzQFO4OSrUSnx
 F570cIQ21Ixq6dpOvAqyAQXKkqO2KeUt9Apcqj6NuX9AF4aZSUWlY8YaiJp9Pg4zTek5b3g1Ric
 3obpLTvs9CTvu2ipFlasTp0hoOMGhLGNRpel2WA+Gw+XGagJU8+ZvdKrkjYzgDdEZrQPsDuafMN
 GPSJktvp+UUXsRj7xqWHTMPYpoe7MebVQEYbzKbGJZ6xr3KQJW5l8LT25iXFd8mSyinBJCxU1qf
 ebazw7tALmoHXTv1YVhfCfg+iTFSsZrWwbYQD0HpwN01rTyYdx2ViJzPTu5L6IDH4yNI5+kyY+b
 aWeUpBObrrNSAytaZlDBCKQ3jRQUPki50Bb/50xYMPcNJBcKrKZq5UDuipJP+6KxcBviK1ceP4J
 GXXk7Ou+maahXUM49HOmyCWnU+51S3x0EXJo+m5UyzP3lNbxksAgW1b25NB7Di2acI1kL6AVeIY
 Aqh4ZptRwb29P6A44iQ==
X-Proofpoint-ORIG-GUID: BYHAWEZguG_oNzE1wUr4QTYYW_oecfSa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfX3+dYow+ZNGEo
 XQcUHk7Vx7xMpvHum0SSc5UcQ3lLHhdk6ar6NdhwsPTc4UvKzm/ZN9iYSfy8QVmCPtZ/o/0lOgn
 zylxiFblxDRYu6Z/xHzfoRAqS8A9kgM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230023
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	HAS_ORG_HEADER(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[15];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	NEURAL_HAM(-0.00)[-0.974];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.210.198:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DNSWL_BLOCKED(0.00)[205.220.168.131:from];
	RCVD_TLS_LAST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 0A16345495
X-Spamd-Bar: ------
Message-ID-Hash: K2KRVSBEMVYIVW2CAAGI5LYJ6WEYOWEA
X-Message-ID-Hash: K2KRVSBEMVYIVW2CAAGI5LYJ6WEYOWEA
X-MailFrom: harshal.dev@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Neeraj Soni <neeraj.soni@oss.qualcomm.com>, Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, Sumit Garg <sumit.garg@oss.qualcomm.com>, Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>, Jens Wiklander <jens.wiklander@oss.qualcomm.com>, Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/K2KRVSBEMVYIVW2CAAGI5LYJ6WEYOWEA/>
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

Hi Eric,

On 23-12-2026 03:16 am, Eric Biggers wrote:
> On Tue, Dec 22, 2026 at 12:07:42PM +0530, Harshal Dev wrote:
>> Qualcomm platforms such as the IQ-9075 EVK now boot with both Qualcomm Trusted
>> Execution Environment (QTEE) and OP-TEE [1]. However, the Qualcomm Inline
>> Crypto Engine (ICE) driver currently only makes SCM calls into QTEE. With the
>> arrival of ICE support on OPTEE [2,3] for Qualcomm platforms, there is a need
>> for TrustZone (TZ) agnostic APIs which re-direct the call to the correct TZ at
>> runtime to request programming of the secure interfaces on the ICE hardware
>> block.
>>     
>> This patch series adds such TZ agnostic APIs to the ICE driver for requesting
>> secure services from either QTEE or OP-TEE depending on whether an SCM driver
>> back-end or a TEE client driver back-end is available at runtime.
>>
>> The ICE driver is an independent platform driver which polls on the
>> availability of a TEE interface (SCM driver) before checking if the ICE secure
>> service is supported by QTEE by querying qcom_scm_is_available(). The TEE
>> subsystem currently does not provide any equivalent function for querying the
>> availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have probed.
>> Thus, this series also adds support for a tee_find_device() function to the TEE
>> subsystem to enable drivers such as ICE to query the availability of a particular
>> TEE interface. Without the introduction of tee_find_device() the ICE driver
>> would indefinitely defer probe until the OPTEE ICE Pseudo TA becomes available
>> on the TEE bus implying that for OPTEE builds without the ICE PTA enabled, the
>> dependent UFS/SDHC storage driver will fail to come online.
>>
>> The TEE bus based client driver for ICE introduced in this series has an ABI
>> with OP-TEE that is 1-1 identical with the SCM driver's ICE ABI with QTEE.
>> This is because both TEEs implement logically similar drivers with the exception
>> that OP-TEE currently does not have Hardware Key Manager v2 support and so the
>> inline encryption functionality with OP-TEE is currently limited to Qualcomm
>> platforms with only Hardware Key Manager v1.
>>
>> Validation:
>> This series has been validated by attempting file system encryption via the
>> fscrypt tool on LeMans IQ-9075 EVK device which boots with OP-TEE and Kodiak
>> Rb3Gen2 device which boots with QTEE.
>>
>> Merge Strategy:
>> All patches in this series except one touch Qualcomm firmware and soc drivers.
>> Hence, it should go via the QCOM-SoC tree. Request the TEE subsystem maintainers
>> to provide an Acknowledgement for this.
>>
>> [1] https://ldts.github.io/qcom-buildroot/index.html
>> [2] https://github.com/OP-TEE/optee_os/pull/7906 (In review)
>> [3] https://github.com/OP-TEE/optee_os/pull/8137 (Draft, depends on PR#7906)
>>
>> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
>> ---
>> Changes in v3:
>> - Removed circular dependency between ICE and ICE_TEE_SERVICE driver by
>>   directly exporting the required functions from ICE_TEE_SERVICE.
>> - Dropped patches 2 and 6 which introduced function pointer registration
>>   to qcom_scm and created circular dependency.
>> - Removed module_platform_driver() from qcom_ice_tee.c to avoid breaking
>>   modular builds.
>> - Fixed qcom_ice_tz_is_available() to use || instead of & which could have
>>   broken ICE on platforms with QTEE.
>> - Moved away from registering "optee" device on the platform bus via a
>>   tee_platform_device_register() API since it wasn't an acceptable
>>   abstraction and wasn't compatible with FF-A ABI.
>> - Introduced tee_find_device() function to the TEE subsystem to query the
>>   availability of a particular TEE back-end device.
>> - Updated qcom_ice_tee_wrapped_key_call() to avoid repeated tee_shm_va()
>>   calls and double clearing of out_buf.
>> - Link to v2: https://lore.kernel.org/r/20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com
>>
>> Changes in v2:
>> - Merged the furnctionality of the middleware ICE service into the ICE
>>   driver as requested by Eric.
>> - Introduced tee_platform_device_register() to fix the issue of indefinite
>>   probe defer in the ICE driver when ICE PTA is not enabled in OPTEE as
>>   pointed out by Eric.
>> - Fixed type "Psuedo" in ICE TEE back-end commit.
>> - Fixed space based indentation with tab in ICE back-end Kconfig.
>> - Ensure tee_shm_get_va() failure is checked and ERR_PTR() returned.
>> - Validate out_shm size everywhere in qcom_ice_tee.c
>> - Zero the memory holding the key when TEE invoke call fails.
>> - Check failure from qcom_ice_tz_ops_register() during probe.
>> - Cross-check out_size and lt_key_size in qcom_ice_tee_generate_key().
>> - Always return 0 when qcom_ice_tee_probe() is success.
>> - Did not collect tags from Abel since significant rework undertaken.
>> - Link to v1: https://lore.kernel.org/r/20261021-ice-migrate-tee-svc-v1-0-b035be7aab0a@oss.qualcomm.com
>>
>> ---
>> Harshal Dev (3):
>>       drivers: tee: Add tee_find_device() to check for a TEE dev
>>       firmware: qcom: Add a TEE bus based ICE back-end
>>       soc: qcom: ice: Migrate to the TZ agnostic ICE APIs
>>
>>  MAINTAINERS                                |   8 +
>>  drivers/firmware/qcom/Kconfig              |  10 +
>>  drivers/firmware/qcom/Makefile             |   1 +
>>  drivers/firmware/qcom/qcom_ice_tee.c       | 396 +++++++++++++++++++++++++++++
>>  drivers/soc/qcom/Kconfig                   |   1 +
>>  drivers/soc/qcom/ice.c                     | 142 +++++++++--
>>  drivers/tee/tee_core.c                     |  18 ++
>>  include/linux/firmware/qcom/qcom_ice_tee.h |  32 +++
>>  include/linux/tee_drv.h                    |  17 ++
>>  9 files changed, 604 insertions(+), 21 deletions(-)
>> ---
>> base-commit: 8f7df005a7564bd7ffa75da9c3085d5b996f1e16
>> change-id: 20261021-ice-migrate-tee-svc-a5cd6959ae36
> 
> 
> I still don't understand why we need a separate TEE client driver here.
> 
> As I suggested on v2, why can't qcom_ice call tee_client_open_context()
> and tee_client_open_session() directly and keep the TEE context and
> session in struct qcom_ice?
> 
> The OP-TEE code can live in a separate source file compiled into
> qcom_ice, similar to how drivers/nvmem/stm32-romem.c handles its OP-TEE
> backend.

Answered last.

> 
> That avoids adding tee_find_device(), avoids 'select QCOM_ICE_TEE'
> ignoring CONFIG_TEE dependencies, removes the global __ice_tee pointer,
> and eliminates synchronizing probe and removal between two separate
> drivers.
> 
> In particular, tee_find_device() does not actually solve the probe
> ordering problem.  OP-TEE calls tee_device_register() before
> optee_enumerate_devices(), so tee_find_device() can succeed before
> qcom_ice_tee has probed. 
> 
> Opening the ICE PTA session directly from qcom_ice avoids depending on
> enumeration altogether.
>

Even though the way stm32-romem.c is doing it seems to work, it has exactly
the same problem that you and Sashiko pointed out here with the current
implementation of tee_find_device(). A race condition bug.

stm32_bsec_optee_ta_open() defers probe until the tee_client_open_context()
is able to find the OPTEE device via the same class_find_device() that
tee_find_device() uses. And so it's possible that even though
tee_client_open_context() succeeds, the STM32MP BSEC PTA has not yet been
enumerated on the TEE bus (equivalent to qcom_ice_tee being probed), and so
stm32_bsec_ta_open_session() could fail even though the PTA is available
in the OPTEE build flashed on the device, just not yet enumerated.
So the same race exists.

The correct solution here I believe is to change the implementation of
tee_find_device() to return a device (or true) only after both the OPTEE
driver and all the PTAs for it have been enumerated. This ensures that
tee_client_open_session() reliably fails only when the PTA is not present
and that it doesn't race with tee_client_open_context().
 
> Jens and Sumit, would that direct approach be acceptable from the TEE
> side?
> 
> If so, the remaining question is how to distinguish OP-TEE not having
> probed yet from OP-TEE not being present at all, so we neither disable
> ICE prematurely nor defer storage probing forever. 
> 
> For DT-based OP-TEE, stm32-romem.c checks for an enabled
> "linaro,optee-tz" DT node and defers only when it is present.
> 
> Would checking DT for "linaro,optee-tz" and "qcom,scm" be sufficient for
> the platforms this series targets, or do we also need to handle FF-A
> OP-TEE without a DT node?

I was not aware that a driver like stm32-romem.c existed. But based on this
discussion it is clear that it has a race condition bug. If we re-implement
tee_find_device() the way I suggested, we can fix the race condition in this
driver as well. :)

On the point of merging the qcom_ice_tee.c code into qcom_ice, it can be
done as you suggested. We can directly call tee_find_device() first and then
tee_client_open_*() APIs like stm32-romem.c, and move away from the
independent TEE client driver model if Sumit and Jens are on-board as well.

Regards,
Harshal

> 
> - Eric

